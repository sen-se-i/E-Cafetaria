// SUST Hall Dining System backend (Node 22+ built-in sqlite, nodemailer for Gmail OTP)
const fs = require('fs');
const http = require('http');
const crypto = require('crypto');
const nodemailer = require('nodemailer');
const { DatabaseSync } = require('node:sqlite');

const envPath = __dirname + '/.env';
if (fs.existsSync(envPath)) {
  for (const line of fs.readFileSync(envPath, 'utf8').split(/\r?\n/)) {
    const t = line.trim();
    if (!t || t.startsWith('#')) continue;
    const eq = t.indexOf('=');
    if (eq > 0) {
      const k = t.slice(0, eq).trim();
      const v = t.slice(eq + 1).trim();
      if (!(k in process.env)) process.env[k] = v;
    }
  }
}

const db = new DatabaseSync(process.env.DB_FILE || __dirname + '/dining.db');
const PORT = process.env.PORT || 3000;
const PAY_WINDOW_MS = 10 * 60 * 1000;      // cash orders expire after 10 minutes if unpaid
const PICKUP_WINDOW_MS = 3 * 3600 * 1000;   // paid orders stay reserved for 3 hours
const FREE_CANCEL_MS = 15 * 60 * 1000;      // free cancel within 15 minutes of payment

db.exec(`
CREATE TABLE IF NOT EXISTS halls(id INTEGER PRIMARY KEY, name TEXT UNIQUE, gender_type TEXT);
CREATE TABLE IF NOT EXISTS users(id INTEGER PRIMARY KEY, email TEXT UNIQUE, name TEXT, role TEXT, salt TEXT, hash TEXT,
  hall_id INTEGER, admin_type TEXT);
CREATE TABLE IF NOT EXISTS sessions(token TEXT PRIMARY KEY, user_id INTEGER);
CREATE TABLE IF NOT EXISTS otps(email TEXT PRIMARY KEY, code TEXT, role TEXT, expires_at INTEGER, attempts INTEGER DEFAULT 0);
CREATE TABLE IF NOT EXISTS menu(id INTEGER PRIMARY KEY, hall_id INTEGER, name TEXT, category TEXT, price REAL, available INTEGER DEFAULT 1);
CREATE TABLE IF NOT EXISTS orders(
  id INTEGER PRIMARY KEY, user_id INTEGER, hall_id INTEGER, day TEXT, token_no INTEGER, code TEXT,
  items TEXT, total REAL, method TEXT, status TEXT, secret TEXT, expires_at INTEGER,
  pickup_expires_at INTEGER, created_at TEXT, paid_at TEXT, served_at TEXT, cancelled_at TEXT,
  refund_amount REAL DEFAULT 0, fee_amount REAL DEFAULT 0, confirmed_by INTEGER, served_by INTEGER);
CREATE TABLE IF NOT EXISTS day_close(
  hall_id INTEGER, day TEXT, menu_id INTEGER, item_name TEXT, cooked INTEGER, sold INTEGER, wasted INTEGER, closed_by INTEGER,
  PRIMARY KEY(hall_id, day, menu_id));
`);
for (const col of [
  'pickup_expires_at INTEGER',
  'cancelled_at TEXT',
  'refund_amount REAL DEFAULT 0',
  'fee_amount REAL DEFAULT 0',
]) {
  try { db.exec(`ALTER TABLE orders ADD COLUMN ${col}`); } catch {}
}

// ───────── helpers ─────────
const HALLS = [
  ['Shah Paran Hall', 'Male'],
  ['Bijoy 24 Hall', 'Male'],
  ['Syed Mujtaba Ali Hall', 'Male'],
  ['Ayesha Siddiqa Hall', 'Female'],
  ['Begum Sirajunnesa Chowdhury Hall', 'Female'],
  ['Fatimah Tuz Zahra Hall', 'Female'],
];
const DEFAULT_MENU = [['ভাত + মুরগি', 'দুপুরের খাবার', 90], ['ভাত + ডিম ভুনা', 'দুপুরের খাবার', 60], ['খিচুড়ি', 'দুপুরের খাবার', 70],
  ['সিঙ্গারা', 'নাস্তা', 10], ['সমুচা', 'নাস্তা', 10], ['বার্গার', 'নাস্তা', 80],
  ['চা', 'পানীয়', 15], ['কফি', 'পানীয়', 30], ['পানি', 'পানীয়', 15]];

const hashPw = (pw, salt) => crypto.scryptSync(pw, salt, 32).toString('hex');
function addUser(email, name, role, pw, hallId, adminType) {
  const salt = crypto.randomBytes(8).toString('hex');
  db.prepare('INSERT INTO users(email,name,role,salt,hash,hall_id,admin_type) VALUES(?,?,?,?,?,?,?)')
    .run(email.toLowerCase(), name, role, salt, hashPw(pw, salt), hallId, adminType || null);
}

if (!db.prepare('SELECT 1 FROM halls LIMIT 1').get()) {
  const h = db.prepare('INSERT INTO halls(name,gender_type) VALUES(?,?)');
  const m = db.prepare('INSERT INTO menu(hall_id,name,category,price) VALUES(?,?,?,?)');
  HALLS.forEach(([n, g]) => {
    const id = h.run(n, g).lastInsertRowid;
    DEFAULT_MENU.forEach(r => m.run(id, ...r));
  });
  addUser('admin@dining.com', 'Hall Manager', 'admin', 'admin123', 1, 'administrative');
  addUser('serving@dining.com', 'Hall Cashier', 'admin', 'serve123', 1, 'serving');
  addUser('student@dining.com', 'Student', 'student', '1234', 1, null);
  console.log('Seeded 6 halls. Demo logins (Shah Paran Hall): admin@dining.com / admin123 (administrative), '
    + 'serving@dining.com / serve123 (serving), student@dining.com / 1234');
}

// Bangladesh time (UTC+6) so "today" rolls over at local midnight
const BD = 6 * 3600 * 1000;
const today = () => new Date(Date.now() + BD).toISOString().slice(0, 10);
const now = () => new Date().toISOString();
const send = (res, code, obj) => { res.writeHead(code, { 'Content-Type': 'application/json; charset=utf-8' }); res.end(JSON.stringify(obj)); };
class HttpErr extends Error { constructor(c, m) { super(m); this.c = c; } }
const readBody = req => new Promise(r => { let d = ''; req.on('data', c => d += c); req.on('end', () => { try { r(JSON.parse(d || '{}')); } catch { r({}); } }); });
const emailRe = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const hallRow = id => db.prepare('SELECT * FROM halls WHERE id=?').get(id);

async function sendOtpMail(toEmail, otp, role) {
  const user = (process.env.GMAIL_USER || '').trim();
  const pass = (process.env.GMAIL_APP_PASSWORD || '').replace(/\s+/g, '');
  if (!user || !pass || user === 'yourgmail@gmail.com' || pass.startsWith('xxxx')) {
    console.log(`[OTP] ${toEmail} (${role}): ${otp}`);
    return false;
  }
  const transporter = nodemailer.createTransport({ service: 'gmail', auth: { user, pass } });
  await transporter.sendMail({
    from: `"SUST Hall Dining" <${user}>`,
    to: toEmail,
    subject: 'SUST Hall Dining Verification Code',
    text: `Your SUST Hall Dining (${role}) verification code is: ${otp}\n\nThis code expires in 10 minutes.`,
  });
  return true;
}

// Unpaid cash orders past 10 min expire; paid reserved orders uncollected past 3 hours auto-expire with 50% refund.
function expireOrders() {
  const ts = Date.now();
  db.prepare("UPDATE orders SET status='expired' WHERE status='pending_payment' AND method='cash' AND expires_at<=?").run(ts);
  const tsIso = now();
  db.prepare(`UPDATE orders SET status='pickup_expired', cancelled_at=?,
    refund_amount=ROUND(total*0.5,2), fee_amount=ROUND(total-ROUND(total*0.5,2),2)
    WHERE status='paid' AND pickup_expires_at IS NOT NULL AND pickup_expires_at<=?`).run(tsIso, ts);
}
setInterval(expireOrders, 30 * 1000).unref();

function pub(o, forOwner) {
  const hall = hallRow(o.hall_id);
  const r = { id: o.id, token_no: o.token_no, hall_id: o.hall_id, hall_name: hall && hall.name, items: JSON.parse(o.items),
    total: o.total, method: o.method, status: o.status, created_at: o.created_at, paid_at: o.paid_at,
    expires_at: o.expires_at, pickup_expires_at: o.pickup_expires_at, cancelled_at: o.cancelled_at,
    refund_amount: o.refund_amount || 0, fee_amount: o.fee_amount || 0 };
  if (forOwner) {
    if (o.status === 'paid') { r.receipt_qr = `R.${o.id}.${o.secret}`; r.code = o.code; }          // receipt: until served
    if (o.status === 'pending_payment' && o.method === 'cash') r.pay_qr = `P.${o.id}.${o.secret}`; // cash: show to cashier
  }
  return r;
}

function markPaid(o, adminId) {
  const ts = Date.now();
  const pickupExp = ts + PICKUP_WINDOW_MS;
  const r = o.method === 'cash'
    ? db.prepare("UPDATE orders SET status='paid',paid_at=?,pickup_expires_at=?,confirmed_by=? WHERE id=? AND status='pending_payment' AND expires_at>?")
        .run(now(), pickupExp, adminId || null, o.id, ts)
    : db.prepare("UPDATE orders SET status='paid',paid_at=?,pickup_expires_at=?,confirmed_by=? WHERE id=? AND status='pending_payment'")
        .run(now(), pickupExp, adminId || null, o.id);
  if (!r.changes) throw new HttpErr(410, 'Order expired or already paid');
}

// ───────── routing ─────────
const routes = [];
const route = (m, p, roles, fn, adminType) =>
  routes.push({ m, re: new RegExp('^' + p.replace(/:(\w+)/g, '(?<$1>[^/]+)') + '$'), roles, fn, adminType });

route('GET', '/halls', null, () => db.prepare('SELECT id,name,gender_type FROM halls ORDER BY id').all());

route('POST', '/auth/send-otp', null, async ({ body }) => {
  const email = String(body.email || '').trim().toLowerCase();
  const role = body.role === 'admin' ? 'admin' : 'student';
  if (!emailRe.test(email)) throw new HttpErr(400, 'Enter a valid email');
  if (db.prepare('SELECT 1 FROM users WHERE email=?').get(email)) throw new HttpErr(409, 'Email already registered');
  const code = String(crypto.randomInt(100000, 999999));
  db.prepare('INSERT OR REPLACE INTO otps(email,code,role,expires_at,attempts) VALUES(?,?,?,?,0)').run(email, code, role, Date.now() + 10 * 60 * 1000);
  let emailed;
  try { emailed = await sendOtpMail(email, code, role); } catch (err) {
    console.error('SMTP error:', err.message);
    throw new HttpErr(502, 'Failed to send OTP email. Check server Gmail settings');
  }
  return { ok: true, emailed };
});

route('POST', '/auth/register', null, ({ body }) => {
  const email = String(body.email || '').trim().toLowerCase();
  const name = String(body.name || '').trim();
  const password = String(body.password || '');
  const otp = String(body.otp || '').trim();
  const role = body.role === 'admin' ? 'admin' : 'student';
  const hallId = parseInt(body.hall_id);
  const adminType = role === 'admin' ? body.admin_type : null;
  if (!emailRe.test(email) || !name || password.length < 4 || !otp) throw new HttpErr(400, 'Name, valid email, OTP and password (min 4) required');
  if (!hallRow(hallId)) throw new HttpErr(400, 'Select your hall');
  if (role === 'admin' && !['serving', 'administrative'].includes(adminType)) throw new HttpErr(400, 'Select admin category');
  const row = db.prepare('SELECT * FROM otps WHERE email=? AND role=?').get(email, role);
  if (!row) throw new HttpErr(400, 'Request OTP first');
  if (Date.now() > row.expires_at) { db.prepare('DELETE FROM otps WHERE email=?').run(email); throw new HttpErr(400, 'OTP expired. Request a new code'); }
  if (row.attempts >= 5) { db.prepare('DELETE FROM otps WHERE email=?').run(email); throw new HttpErr(429, 'Too many attempts. Request a new OTP'); }
  if (row.code !== otp) { db.prepare('UPDATE otps SET attempts = attempts + 1 WHERE email=?').run(email); throw new HttpErr(400, 'Invalid OTP'); }
  if (db.prepare('SELECT 1 FROM users WHERE email=?').get(email)) throw new HttpErr(409, 'Email already registered');
  addUser(email, name, role, password, hallId, adminType);
  db.prepare('DELETE FROM otps WHERE email=?').run(email);
  return login(email, password, role);
});

route('POST', '/auth/forgot-otp', null, async ({ body }) => {
  const email = String(body.email || '').trim().toLowerCase();
  const role = body.role === 'admin' ? 'admin' : 'student';
  if (!emailRe.test(email)) throw new HttpErr(400, 'Enter a valid email');
  const u = db.prepare('SELECT id FROM users WHERE email=? AND role=?').get(email, role);
  if (!u) throw new HttpErr(404, `No ${role} account found with this email`);
  const code = String(crypto.randomInt(100000, 999999));
  db.prepare('INSERT OR REPLACE INTO otps(email,code,role,expires_at,attempts) VALUES(?,?,?,?,0)').run(email, code, `reset_${role}`, Date.now() + 10 * 60 * 1000);
  let emailed;
  try { emailed = await sendOtpMail(email, code, `${role} password reset`); } catch (err) {
    console.error('SMTP error:', err.message);
    throw new HttpErr(502, 'Failed to send OTP email. Check server Gmail settings');
  }
  return { ok: true, emailed };
});

route('POST', '/auth/reset-password', null, ({ body }) => {
  const email = String(body.email || '').trim().toLowerCase();
  const otp = String(body.otp || '').trim();
  const password = String(body.password || '');
  const role = body.role === 'admin' ? 'admin' : 'student';
  if (!emailRe.test(email) || !otp || password.length < 4) throw new HttpErr(400, 'Valid email, OTP and new password (min 4) required');
  const otpRole = `reset_${role}`;
  const row = db.prepare('SELECT * FROM otps WHERE email=? AND role=?').get(email, otpRole);
  if (!row) throw new HttpErr(400, 'Request OTP first');
  if (Date.now() > row.expires_at) { db.prepare('DELETE FROM otps WHERE email=?').run(email); throw new HttpErr(400, 'OTP expired. Request a new code'); }
  if (row.attempts >= 5) { db.prepare('DELETE FROM otps WHERE email=?').run(email); throw new HttpErr(429, 'Too many attempts. Request a new OTP'); }
  if (row.code !== otp) { db.prepare('UPDATE otps SET attempts = attempts + 1 WHERE email=?').run(email); throw new HttpErr(400, 'Invalid OTP'); }
  const u = db.prepare('SELECT id FROM users WHERE email=? AND role=?').get(email, role);
  if (!u) throw new HttpErr(404, 'Account not found');
  const salt = crypto.randomBytes(8).toString('hex');
  db.prepare('UPDATE users SET salt=?, hash=? WHERE id=?').run(salt, hashPw(password, salt), u.id);
  db.prepare('DELETE FROM otps WHERE email=?').run(email);
  db.prepare('DELETE FROM sessions WHERE user_id=?').run(u.id);
  return { ok: true };
});

route('POST', '/auth/login', null, ({ body }) => login(body.email, body.password, body.role));
function login(email, pw, expectedRole) {
  const u = db.prepare('SELECT * FROM users WHERE email=?').get(String(email || '').trim().toLowerCase());
  if (!u || hashPw(pw || '', u.salt) !== u.hash) throw new HttpErr(401, 'Wrong email or password');
  if (expectedRole && u.role !== expectedRole) throw new HttpErr(403, `This account is not ${expectedRole}`);
  const token = crypto.randomBytes(24).toString('hex');
  db.prepare('INSERT INTO sessions VALUES(?,?)').run(token, u.id);
  const hall = hallRow(u.hall_id);
  return { token, user: { id: u.id, name: u.name, role: u.role, email: u.email, hall_id: u.hall_id, hall_name: hall && hall.name, admin_type: u.admin_type } };
}

// Menu: admins always see their own hall; students pick any hall with ?hall=ID
route('GET', '/menu', ['student', 'admin'], ({ user, query }) => {
  const hallId = user.role === 'admin' ? user.hall_id : parseInt(query.hall || user.hall_id);
  return db.prepare('SELECT * FROM menu WHERE hall_id=? ORDER BY category,name').all(hallId);
});
route('POST', '/menu', ['admin'], ({ body, user }) => {
  if (!body.name || !(body.price >= 0)) throw new HttpErr(400, 'Name and price required');
  db.prepare('INSERT INTO menu(hall_id,name,category,price) VALUES(?,?,?,?)').run(user.hall_id, body.name, body.category || 'Other', body.price);
  return { ok: true };
}, 'administrative');
route('PUT', '/menu/:id', ['admin'], ({ body, params, user }) => {
  db.prepare('UPDATE menu SET name=?,category=?,price=?,available=? WHERE id=? AND hall_id=?')
    .run(body.name, body.category, body.price, body.available ? 1 : 0, params.id, user.hall_id);
  return { ok: true };
}, 'administrative');
route('DELETE', '/menu/:id', ['admin'], ({ params, user }) => {
  db.prepare('DELETE FROM menu WHERE id=? AND hall_id=?').run(params.id, user.hall_id);
  return { ok: true };
}, 'administrative');

// ───────── student orders ─────────
route('POST', '/orders', ['student'], ({ body, user }) => {
  const { items, method } = body;
  const hallId = parseInt(body.hall_id);
  if (!hallRow(hallId)) throw new HttpErr(400, 'Select a hall');
  if (!Array.isArray(items) || !items.length) throw new HttpErr(400, 'Cart is empty');
  if (!['bkash', 'cash'].includes(method)) throw new HttpErr(400, 'Bad payment method');
  let total = 0; const lines = [];
  for (const it of items) {
    const m = db.prepare('SELECT * FROM menu WHERE id=? AND hall_id=?').get(it.id, hallId);
    const q = parseInt(it.qty);
    if (!m || !m.available) throw new HttpErr(400, `${m ? m.name : 'Item'} is not available`);
    if (!(q > 0 && q < 50)) throw new HttpErr(400, 'Bad quantity');
    total += m.price * q; lines.push({ id: m.id, name: m.name, price: m.price, qty: q });
  }
  const day = today();
  const tokenNo = (db.prepare('SELECT MAX(token_no) n FROM orders WHERE day=? AND hall_id=?').get(day, hallId).n || 0) + 1;
  let code;
  do { code = String(crypto.randomInt(100000, 999999)); }
  while (db.prepare("SELECT 1 FROM orders WHERE hall_id=? AND code=? AND status IN ('pending_payment','paid')").get(hallId, code));
  const info = db.prepare(`INSERT INTO orders(user_id,hall_id,day,token_no,code,items,total,method,status,secret,expires_at,created_at)
    VALUES(?,?,?,?,?,?,?,?,?,?,?,?)`).run(user.id, hallId, day, tokenNo, code, JSON.stringify(lines), total, method,
    'pending_payment', crypto.randomBytes(16).toString('hex'), method === 'cash' ? Date.now() + PAY_WINDOW_MS : null, now());
  const o = db.prepare('SELECT * FROM orders WHERE id=?').get(info.lastInsertRowid);
  if (method === 'bkash') { markPaid(o); } // bKash: pays immediately (no payment QR time limit) and reserves food for 3h
  return pub(db.prepare('SELECT * FROM orders WHERE id=?').get(o.id), true);
});

route('POST', '/orders/:id/cancel', ['student'], ({ params, user }) => {
  expireOrders();
  const o = db.prepare('SELECT * FROM orders WHERE id=? AND user_id=?').get(params.id, user.id);
  if (!o) throw new HttpErr(404, 'Order not found');
  if (o.status === 'pending_payment') {
    db.prepare("UPDATE orders SET status='cancelled',cancelled_at=?,refund_amount=0,fee_amount=0 WHERE id=? AND status='pending_payment'")
      .run(now(), o.id);
    return pub(db.prepare('SELECT * FROM orders WHERE id=?').get(o.id), true);
  }
  if (o.status !== 'paid') {
    throw new HttpErr(409, o.status === 'pickup_expired'
      ? 'Pickup window (3h) already expired; 50% refunded'
      : `Cannot cancel order (${o.status})`);
  }
  const paidMs = Date.parse(o.paid_at);
  const free = Date.now() - paidMs <= FREE_CANCEL_MS;
  const fee = free ? 0 : Math.round(o.total * 0.25 * 100) / 100;
  const refund = Math.round((o.total - fee) * 100) / 100;
  const r = db.prepare("UPDATE orders SET status='cancelled',cancelled_at=?,refund_amount=?,fee_amount=? WHERE id=? AND status='paid'")
    .run(now(), refund, fee, o.id);
  if (!r.changes) throw new HttpErr(409, 'Order state changed');
  return pub(db.prepare('SELECT * FROM orders WHERE id=?').get(o.id), true);
});

route('GET', '/orders/mine', ['student'], ({ user }) => {
  expireOrders();
  return db.prepare('SELECT * FROM orders WHERE user_id=? ORDER BY id DESC LIMIT 100').all(user.id).map(o => pub(o, true));
});

// ───────── admin: scanning (payment QR + receipt QR + 6-digit fallback) ─────────
route('POST', '/admin/scan', ['admin'], ({ body, user }) => {
  expireOrders();
  let o;
  if (body.code) {
    o = db.prepare("SELECT * FROM orders WHERE hall_id=? AND code=? AND status='paid'").get(user.hall_id, String(body.code).trim());
    if (!o) throw new HttpErr(404, 'No paid order with this code');
  } else {
    const [kind, id, secret] = String(body.qr || '').split('.');
    o = db.prepare('SELECT * FROM orders WHERE id=?').get(id || 0);
    if (!['P', 'R'].includes(kind) || !o || o.secret !== secret) throw new HttpErr(404, 'Invalid QR');
    if (o.hall_id !== user.hall_id) throw new HttpErr(403, `Wrong hall — this order is for ${hallRow(o.hall_id).name}`);
    if (kind === 'P') {
      if (o.status === 'expired') throw new HttpErr(410, 'Payment time expired. Order cancelled');
      if (o.status !== 'pending_payment') throw new HttpErr(409, 'Payment already confirmed');
      markPaid(o, user.id);
      return { kind: 'payment', order: pub(db.prepare('SELECT * FROM orders WHERE id=?').get(o.id), false) };
    }
  }
  // receipt redeem (single use)
  if (o.status === 'served') throw new HttpErr(410, 'Receipt already used');
  if (o.status === 'pickup_expired') throw new HttpErr(410, '3-hour pickup time expired. 50% refunded');
  if (o.status === 'cancelled') throw new HttpErr(410, 'Order was cancelled');
  if (o.status !== 'paid') throw new HttpErr(402, o.status === 'expired' ? 'Order expired' : 'Not paid');
  const r = db.prepare("UPDATE orders SET status='served',served_at=?,served_by=? WHERE id=? AND status='paid'").run(now(), user.id, o.id);
  if (!r.changes) throw new HttpErr(410, 'Receipt already used');
  const stu = db.prepare('SELECT name FROM users WHERE id=?').get(o.user_id);
  return { kind: 'serve', student: stu && stu.name, order: pub(db.prepare('SELECT * FROM orders WHERE id=?').get(o.id), false) };
});

route('GET', '/admin/orders', ['admin'], ({ user }) => {
  expireOrders();
  return db.prepare("SELECT * FROM orders WHERE hall_id=? AND day=? AND status IN ('pending_payment','paid','served','cancelled','pickup_expired') ORDER BY id DESC")
    .all(user.hall_id, today()).map(o => pub(o, false));
});

// ───────── admin (administrative): day close + history ─────────
function soldByItem(hallId, day) {
  const sold = {};
  for (const o of db.prepare("SELECT items FROM orders WHERE hall_id=? AND day=? AND status IN ('paid','served')").all(hallId, day))
    for (const i of JSON.parse(o.items)) sold[i.id] = (sold[i.id] || 0) + i.qty;
  return sold;
}

route('GET', '/admin/dayclose', ['admin'], ({ user }) => {
  const day = today(), sold = soldByItem(user.hall_id, day);
  const saved = {};
  for (const r of db.prepare('SELECT * FROM day_close WHERE hall_id=? AND day=?').all(user.hall_id, day)) saved[r.menu_id] = r.cooked;
  return { day, items: db.prepare('SELECT id,name FROM menu WHERE hall_id=? ORDER BY category,name').all(user.hall_id)
    .map(m => ({ id: m.id, name: m.name, sold: sold[m.id] || 0, cooked: saved[m.id] ?? null })) };
}, 'administrative');

// body: { items: [{id, cooked}] }   wasted = cooked - sold
route('POST', '/admin/dayclose', ['admin'], ({ body, user }) => {
  const day = today(), sold = soldByItem(user.hall_id, day);
  const rows = [];
  for (const it of body.items || []) {
    if (it.cooked === null || it.cooked === undefined || it.cooked === '') continue;
    const m = db.prepare('SELECT * FROM menu WHERE id=? AND hall_id=?').get(it.id, user.hall_id);
    const cooked = parseInt(it.cooked), s = sold[it.id] || 0;
    if (!m || !(cooked >= 0)) throw new HttpErr(400, 'Bad quantity');
    if (cooked < s) throw new HttpErr(400, `${m.name}: cooked (${cooked}) is less than sold (${s}). Please recheck`);
    rows.push([user.hall_id, day, m.id, m.name, cooked, s, cooked - s, user.id]);
  }
  const ins = db.prepare('INSERT OR REPLACE INTO day_close VALUES(?,?,?,?,?,?,?,?)');
  rows.forEach(r => ins.run(...r));
  return { ok: true, saved: rows.length };
}, 'administrative');

route('GET', '/admin/history', ['admin'], ({ user, query }) => {
  const days = Math.min(parseInt(query.days) || 14, 90);
  const out = [];
  const dayList = db.prepare(`SELECT DISTINCT day FROM (SELECT day FROM orders WHERE hall_id=? UNION SELECT day FROM day_close WHERE hall_id=?)
    ORDER BY day DESC LIMIT ?`).all(user.hall_id, user.hall_id, days);
  for (const { day } of dayList) {
    const paid = db.prepare("SELECT * FROM orders WHERE hall_id=? AND day=? AND status IN ('paid','served')").all(user.hall_id, day);
    const fees = db.prepare("SELECT COALESCE(SUM(fee_amount),0) f, COALESCE(SUM(refund_amount),0) r FROM orders WHERE hall_id=? AND day=? AND status IN ('cancelled','pickup_expired')").get(user.hall_id, day);
    const sum = f => paid.filter(f).reduce((s, o) => s + o.total, 0);
    out.push({
      day, orders: paid.length, served: paid.filter(o => o.status === 'served').length,
      total: Math.round((sum(() => true) + fees.f) * 100) / 100, cash: sum(o => o.method === 'cash'), bkash: sum(o => o.method === 'bkash'),
      fees: fees.f, refunds: fees.r,
      expired: db.prepare("SELECT COUNT(*) n FROM orders WHERE hall_id=? AND day=? AND status='expired'").get(user.hall_id, day).n,
      pickup_expired: db.prepare("SELECT COUNT(*) n FROM orders WHERE hall_id=? AND day=? AND status='pickup_expired'").get(user.hall_id, day).n,
      cancelled: db.prepare("SELECT COUNT(*) n FROM orders WHERE hall_id=? AND day=? AND status='cancelled'").get(user.hall_id, day).n,
      items: db.prepare('SELECT item_name name,cooked,sold,wasted FROM day_close WHERE hall_id=? AND day=? ORDER BY item_name').all(user.hall_id, day),
      closed: !!db.prepare('SELECT 1 FROM day_close WHERE hall_id=? AND day=?').get(user.hall_id, day),
      staff: db.prepare(`SELECT u.name, SUM(c) confirmed, SUM(s) served FROM (
          SELECT confirmed_by uid, COUNT(*) c, 0 s FROM orders WHERE hall_id=? AND day=? AND confirmed_by IS NOT NULL GROUP BY confirmed_by
          UNION ALL SELECT served_by, 0, COUNT(*) FROM orders WHERE hall_id=? AND day=? AND served_by IS NOT NULL GROUP BY served_by)
        JOIN users u ON u.id=uid GROUP BY u.id`).all(user.hall_id, day, user.hall_id, day),
    });
  }
  return out;
}, 'administrative');

http.createServer(async (req, res) => {
  try {
    const [path, qs] = req.url.split('?');
    const query = Object.fromEntries(new URLSearchParams(qs || ''));
    for (const r of routes) {
      const mt = r.m === req.method && r.re.exec(path);
      if (!mt) continue;
      let user = null;
      if (r.roles) {
        const t = (req.headers.authorization || '').replace('Bearer ', '');
        user = db.prepare('SELECT u.* FROM sessions s JOIN users u ON u.id=s.user_id WHERE s.token=?').get(t);
        if (!user) throw new HttpErr(401, 'Please login');
        if (!r.roles.includes(user.role)) throw new HttpErr(403, 'Not allowed');
        if (r.adminType && user.admin_type !== r.adminType) throw new HttpErr(403, 'Only administrative admins can do this');
      }
      return send(res, 200, await r.fn({ body: await readBody(req), params: mt.groups || {}, query, user }));
    }
    throw new HttpErr(404, 'Not found');
  } catch (e) {
    if (!(e instanceof HttpErr)) console.error(e);
    send(res, e.c || 500, { error: e.message });
  }
}).listen(PORT, '0.0.0.0', () => console.log('SUST Hall Dining server on port ' + PORT));
