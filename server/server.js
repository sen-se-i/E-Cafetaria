// E-Cafetaria local backend (Node 22+ built-in sqlite, nodemailer for Gmail OTP)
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

const db = new DatabaseSync(__dirname + '/canteen.db');
const PORT = process.env.PORT || 3000;

db.exec(`
CREATE TABLE IF NOT EXISTS users(id INTEGER PRIMARY KEY, email TEXT UNIQUE, name TEXT, role TEXT, salt TEXT, hash TEXT);
CREATE TABLE IF NOT EXISTS sessions(token TEXT PRIMARY KEY, user_id INTEGER);
CREATE TABLE IF NOT EXISTS otps(email TEXT PRIMARY KEY, code TEXT, role TEXT, expires_at INTEGER, attempts INTEGER DEFAULT 0);
CREATE TABLE IF NOT EXISTS menu(id INTEGER PRIMARY KEY, name TEXT, category TEXT, price REAL, available INTEGER DEFAULT 1);
CREATE TABLE IF NOT EXISTS orders(
  id INTEGER PRIMARY KEY, user_id INTEGER, day TEXT, token_no INTEGER, code TEXT,
  items TEXT, total REAL, method TEXT, paid INTEGER DEFAULT 0,
  status TEXT, qr_secret TEXT, redeemed INTEGER DEFAULT 0, created_at TEXT, paid_at TEXT, redeemed_at TEXT);
`);

async function sendOtpMail(toEmail, otp, role) {
  const user = (process.env.GMAIL_USER || '').trim();
  const pass = (process.env.GMAIL_APP_PASSWORD || '').replace(/\s+/g, '');
  if (!user || !pass || user === 'yourgmail@gmail.com' || pass.startsWith('xxxx')) {
    console.log(`[OTP] ${toEmail} (${role}): ${otp}`);
    return false;
  }
  const transporter = nodemailer.createTransport({ service: 'gmail', auth: { user, pass } });
  await transporter.sendMail({
    from: `"E-Cafetaria" <${user}>`,
    to: toEmail,
    subject: 'E-Cafetaria Verification Code',
    text: `Your E-Cafetaria (${role}) verification code is: ${otp}\n\nThis code expires in 10 minutes.`,
  });
  return true;
}

const hashPw = (pw, salt) => crypto.scryptSync(pw, salt, 32).toString('hex');
function addUser(email, name, role, pw) {
  const salt = crypto.randomBytes(8).toString('hex');
  db.prepare('INSERT INTO users(email,name,role,salt,hash) VALUES(?,?,?,?,?)').run(email.toLowerCase(), name, role, salt, hashPw(pw, salt));
}
if (!db.prepare('SELECT 1 FROM users LIMIT 1').get()) {
  addUser('admin@ecafetaria.com', 'Admin', 'admin', 'admin123');
  addUser('student@ecafetaria.com', 'Student', 'student', '1234');
  const m = db.prepare('INSERT INTO menu(name,category,price) VALUES(?,?,?)');
  [['ভাত + মুরগি', 'দুপুরের খাবার', 90], ['ভাত + ডিম ভুনা', 'দুপুরের খাবার', 60], ['খিচুড়ি', 'দুপুরের খাবার', 70],
   ['সিঙ্গারা', 'নাস্তা', 10], ['সমুচা', 'নাস্তা', 10], ['বার্গার', 'নাস্তা', 80],
   ['চা', 'পানীয়', 15], ['কফি', 'পানীয়', 30], ['পানি', 'পানীয়', 15]].forEach(r => m.run(...r));
  console.log('Seeded: admin@ecafetaria.com / admin123, student@ecafetaria.com / 1234');
}

const today = () => new Date().toISOString().slice(0, 10);
const now = () => new Date().toISOString();
const send = (res, code, obj) => { res.writeHead(code, { 'Content-Type': 'application/json; charset=utf-8' }); res.end(JSON.stringify(obj)); };
class HttpErr extends Error { constructor(c, m) { super(m); this.c = c; } }
const readBody = req => new Promise(r => { let d = ''; req.on('data', c => d += c); req.on('end', () => { try { r(JSON.parse(d || '{}')); } catch { r({}); } }); });

function pub(o, withQr) {
  const r = { id: o.id, token_no: o.token_no, code: o.code, items: JSON.parse(o.items), total: o.total, method: o.method,
    paid: !!o.paid, status: o.status, redeemed: !!o.redeemed, created_at: o.created_at };
  if (withQr && o.paid && !o.redeemed) r.qr = `${o.id}.${o.qr_secret}`;
  return r;
}

const routes = [];
const route = (m, p, roles, fn) => routes.push({ m, re: new RegExp('^' + p.replace(/:(\w+)/g, '(?<$1>[^/]+)') + '$'), roles, fn });
const emailRe = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

route('POST', '/auth/send-otp', null, async ({ body }) => {
  const email = String(body.email || '').trim().toLowerCase();
  const role = body.role === 'admin' ? 'admin' : 'student';
  if (!emailRe.test(email)) throw new HttpErr(400, 'Enter a valid email');
  if (db.prepare('SELECT 1 FROM users WHERE email=?').get(email)) throw new HttpErr(409, 'Email already registered');
  const code = String(crypto.randomInt(100000, 999999));
  const expiresAt = Date.now() + 10 * 60 * 1000;
  db.prepare('INSERT OR REPLACE INTO otps(email,code,role,expires_at,attempts) VALUES(?,?,?,?,0)').run(email, code, role, expiresAt);
  let emailed;
  try {
    emailed = await sendOtpMail(email, code, role);
  } catch (err) {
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
  if (!emailRe.test(email) || !name || password.length < 4 || !otp) {
    throw new HttpErr(400, 'Name, valid email, OTP and password (min 4) required');
  }
  const row = db.prepare('SELECT * FROM otps WHERE email=? AND role=?').get(email, role);
  if (!row) throw new HttpErr(400, 'Request OTP first');
  if (Date.now() > row.expires_at) {
    db.prepare('DELETE FROM otps WHERE email=?').run(email);
    throw new HttpErr(400, 'OTP expired. Request a new code');
  }
  if (row.attempts >= 5) {
    db.prepare('DELETE FROM otps WHERE email=?').run(email);
    throw new HttpErr(429, 'Too many attempts. Request a new OTP');
  }
  if (row.code !== otp) {
    db.prepare('UPDATE otps SET attempts = attempts + 1 WHERE email=?').run(email);
    throw new HttpErr(400, 'Invalid OTP');
  }
  if (db.prepare('SELECT 1 FROM users WHERE email=?').get(email)) throw new HttpErr(409, 'Email already registered');
  addUser(email, name, role, password);
  db.prepare('DELETE FROM otps WHERE email=?').run(email);
  return login(email, password, role);
});

route('POST', '/auth/login', null, ({ body }) => login(body.email, body.password, body.role));
function login(email, pw, expectedRole) {
  const u = db.prepare('SELECT * FROM users WHERE email=?').get(String(email || '').trim().toLowerCase());
  if (!u || hashPw(pw || '', u.salt) !== u.hash) throw new HttpErr(401, 'Wrong email or password');
  if (expectedRole && u.role !== expectedRole) throw new HttpErr(403, `This account is not ${expectedRole}`);
  const token = crypto.randomBytes(24).toString('hex');
  db.prepare('INSERT INTO sessions VALUES(?,?)').run(token, u.id);
  return { token, user: { id: u.id, name: u.name, role: u.role, email: u.email } };
}

route('GET', '/menu', ['student', 'admin'], () => db.prepare('SELECT * FROM menu ORDER BY category,name').all());
route('POST', '/menu', ['admin'], ({ body }) => {
  if (!body.name || !(body.price >= 0)) throw new HttpErr(400, 'Name and price required');
  db.prepare('INSERT INTO menu(name,category,price) VALUES(?,?,?)').run(body.name, body.category || 'Other', body.price);
  return { ok: true };
});
route('PUT', '/menu/:id', ['admin'], ({ body, params }) => {
  db.prepare('UPDATE menu SET name=?,category=?,price=?,available=? WHERE id=?').run(body.name, body.category, body.price, body.available ? 1 : 0, params.id);
  return { ok: true };
});
route('DELETE', '/menu/:id', ['admin'], ({ params }) => { db.prepare('DELETE FROM menu WHERE id=?').run(params.id); return { ok: true }; });

route('POST', '/orders', ['student'], ({ body, user }) => {
  const { items, method } = body;
  if (!Array.isArray(items) || !items.length) throw new HttpErr(400, 'Cart is empty');
  if (!['online', 'cash'].includes(method)) throw new HttpErr(400, 'Bad payment method');
  let total = 0; const lines = [];
  for (const it of items) {
    const m = db.prepare('SELECT * FROM menu WHERE id=?').get(it.id);
    const q = parseInt(it.qty);
    if (!m || !m.available) throw new HttpErr(400, `${m ? m.name : 'Item'} is not available`);
    if (!(q > 0 && q < 50)) throw new HttpErr(400, 'Bad quantity');
    total += m.price * q; lines.push({ id: m.id, name: m.name, price: m.price, qty: q });
  }
  const day = today();
  const tokenNo = (db.prepare('SELECT MAX(token_no) n FROM orders WHERE day=?').get(day).n || 0) + 1;
  const code = String(crypto.randomInt(100000, 999999));
  const paid = method === 'online' ? 1 : 0;
  const info = db.prepare(`INSERT INTO orders(user_id,day,token_no,code,items,total,method,paid,status,qr_secret,created_at,paid_at)
    VALUES(?,?,?,?,?,?,?,?,?,?,?,?)`).run(user.id, day, tokenNo, code, JSON.stringify(lines), total, method, paid,
    paid ? 'placed' : 'awaiting_payment', crypto.randomBytes(16).toString('hex'), now(), paid ? now() : null);
  return pub(db.prepare('SELECT * FROM orders WHERE id=?').get(info.lastInsertRowid), true);
});

route('GET', '/orders/mine', ['student'], ({ user }) =>
  db.prepare('SELECT * FROM orders WHERE user_id=? ORDER BY id DESC LIMIT 50').all(user.id).map(o => pub(o, true)));

// Admin: orders, cash confirm, kitchen status, single-use QR redeem, report
route('GET', '/admin/orders', ['admin'], () =>
  db.prepare("SELECT * FROM orders WHERE day=? AND redeemed=0 ORDER BY id").all(today()).map(o => pub(o, false)));

route('POST', '/admin/pay/:id', ['admin'], ({ params }) => {
  const r = db.prepare("UPDATE orders SET paid=1,status='placed',paid_at=? WHERE id=? AND paid=0 AND method='cash'").run(now(), params.id);
  if (!r.changes) throw new HttpErr(409, 'Already paid');
  return pub(db.prepare('SELECT * FROM orders WHERE id=?').get(params.id), false);
});

route('POST', '/admin/status/:id', ['admin'], ({ params, body }) => {
  if (!['preparing', 'ready'].includes(body.status)) throw new HttpErr(400, 'Bad status');
  const r = db.prepare("UPDATE orders SET status=? WHERE id=? AND paid=1 AND redeemed=0").run(body.status, params.id);
  if (!r.changes) throw new HttpErr(409, 'Order not paid or already delivered');
  return { ok: true };
});

route('POST', '/redeem', ['admin'], ({ body }) => {
  const [id, secret] = String(body.qr || '').split('.');
  const o = db.prepare('SELECT * FROM orders WHERE id=?').get(id || 0);
  if (!o || o.qr_secret !== secret) throw new HttpErr(404, 'Invalid QR');
  if (!o.paid) throw new HttpErr(402, 'Not paid');
  if (o.redeemed) throw new HttpErr(410, 'Already used');
  if (o.status !== 'ready') throw new HttpErr(409, `Token #${o.token_no} not ready yet`);
  const r = db.prepare("UPDATE orders SET redeemed=1,status='delivered',redeemed_at=? WHERE id=? AND redeemed=0").run(now(), o.id);
  if (!r.changes) throw new HttpErr(410, 'Already used');
  return pub(db.prepare('SELECT * FROM orders WHERE id=?').get(o.id), false);
});

route('GET', '/admin/report', ['admin'], () => {
  const rows = db.prepare('SELECT * FROM orders WHERE day=? AND paid=1').all(today());
  const sum = f => rows.filter(f).reduce((s, o) => s + o.total, 0);
  return { orders: rows.length, total: sum(() => true), cash: sum(o => o.method === 'cash'), online: sum(o => o.method === 'online') };
});

http.createServer(async (req, res) => {
  try {
    const path = req.url.split('?')[0];
    for (const r of routes) {
      const mt = r.m === req.method && r.re.exec(path);
      if (!mt) continue;
      let user = null;
      if (r.roles) {
        const t = (req.headers.authorization || '').replace('Bearer ', '');
        user = db.prepare('SELECT u.* FROM sessions s JOIN users u ON u.id=s.user_id WHERE s.token=?').get(t);
        if (!user) throw new HttpErr(401, 'Please login');
        if (!r.roles.includes(user.role)) throw new HttpErr(403, 'Not allowed');
      }
      return send(res, 200, await r.fn({ body: await readBody(req), params: mt.groups || {}, user }));
    }
    throw new HttpErr(404, 'Not found');
  } catch (e) {
    if (!(e instanceof HttpErr)) console.error(e);
    send(res, e.c || 500, { error: e.message });
  }
}).listen(PORT, '0.0.0.0', () => console.log('E-Cafetaria server on port ' + PORT));
