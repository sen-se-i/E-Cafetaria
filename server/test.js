// API flow test: node test.js   (starts its own server on a temp DB)
const { spawn } = require('child_process');
const fs = require('fs');
const os = require('os');
const path = require('path');
const dbFile = path.join(os.tmpdir(), 'dining-test-' + Date.now() + '.db');
const PORT = 3999, B = `http://127.0.0.1:${PORT}`;
let pass = 0, fail = 0;
const ok = (c, m) => { c ? pass++ : fail++; console.log((c ? 'PASS ' : 'FAIL ') + m); };
async function call(m, p, token, body) {
  const r = await fetch(B + p, { method: m, headers: { 'Content-Type': 'application/json', ...(token && { Authorization: 'Bearer ' + token }) }, body: body && JSON.stringify(body) });
  return { s: r.status, d: await r.json() };
}
const login = async (email, password, role) => (await call('POST', '/auth/login', null, { email, password, role })).d.token;

(async () => {
  const srv = spawn('node', ['server.js'], { cwd: __dirname, env: { ...process.env, PORT, DB_FILE: dbFile, GMAIL_USER: '' } });
  srv.stderr.on('data', d => process.stderr.write(d));
  await new Promise(r => setTimeout(r, 1500));
  try {
    const halls = (await call('GET', '/halls')).d;
    ok(halls.length === 6, '6 halls seeded');
    const adm = await login('admin@dining.com', 'admin123', 'admin');
    const srvg = await login('serving@dining.com', 'serve123', 'admin');
    const stu = await login('student@dining.com', '1234', 'student');

    // hall menu
    const menu1 = (await call('GET', '/menu?hall=1', stu)).d, menu2 = (await call('GET', '/menu?hall=2', stu)).d;
    ok(menu1.length > 0 && menu2.length > 0 && menu1[0].hall_id !== menu2[0].hall_id, 'student sees menu per hall');

    // bKash: instantly paid (no cash payment expiry), receipt qr present, reserved for 3h
    const b = (await call('POST', '/orders', stu, { hall_id: 1, method: 'bkash', items: [{ id: menu1[0].id, qty: 2 }] })).d;
    ok(b.status === 'paid' && b.receipt_qr && b.code && b.expires_at === null && b.pickup_expires_at > Date.now(), 'bkash order paid instantly with 3h reservation and no payment deadline');

    // student can order from another hall (any hall)
    const o2 = (await call('POST', '/orders', stu, { hall_id: 2, method: 'bkash', items: [{ id: menu2[0].id, qty: 1 }] })).d;
    ok(o2.status === 'paid' && o2.hall_id === 2, 'student can order from any hall');
    // item from wrong hall rejected
    ok((await call('POST', '/orders', stu, { hall_id: 2, method: 'cash', items: [{ id: menu1[0].id, qty: 1 }] })).s === 400, 'item from another hall rejected');

    // wrong-hall admin cannot serve: serving admin is hall 1, o2 is hall 2
    ok((await call('POST', '/admin/scan', srvg, { qr: o2.receipt_qr })).s === 403, 'wrong hall scan rejected');

    // serve via QR (serving staff), second scan rejected
    let r = await call('POST', '/admin/scan', srvg, { qr: b.receipt_qr });
    ok(r.s === 200 && r.d.kind === 'serve', 'serving staff serves receipt');
    ok((await call('POST', '/admin/scan', srvg, { qr: b.receipt_qr })).s === 410, 'receipt single-use');
    const hist = (await call('GET', '/orders/mine', stu)).d;
    const served = hist.find(o => o.id === b.id);
    ok(served.status === 'served' && !served.receipt_qr, 'served order stays in history without receipt QR');

    // cash flow
    const c = (await call('POST', '/orders', stu, { hall_id: 1, method: 'cash', items: [{ id: menu1[1].id, qty: 1 }] })).d;
    ok(c.status === 'pending_payment' && c.pay_qr && !c.receipt_qr, 'cash order pending with payment QR');
    ok((await call('POST', '/admin/scan', srvg, { qr: c.pay_qr })).d.kind === 'payment', 'admin scan confirms cash payment');
    ok((await call('POST', '/admin/scan', srvg, { qr: c.pay_qr })).s === 409, 'payment QR cannot be reused');
    const cm = (await call('GET', '/orders/mine', stu)).d.find(o => o.id === c.id);
    ok(cm.status === 'paid' && cm.receipt_qr, 'cash order now has receipt QR');
    // 6-digit fallback
    r = await call('POST', '/admin/scan', srvg, { code: cm.code });
    ok(r.s === 200 && r.d.kind === 'serve', 'serve by 6-digit fallback code');

    // expiry: cash unpaid > 10m expires
    const e = (await call('POST', '/orders', stu, { hall_id: 1, method: 'cash', items: [{ id: menu1[2].id, qty: 1 }] })).d;
    const { DatabaseSync } = require('node:sqlite');
    const d2 = new DatabaseSync(dbFile);
    d2.prepare('UPDATE orders SET expires_at=? WHERE id=?').run(Date.now() - 1000, e.id);
    ok((await call('POST', '/admin/scan', adm, { qr: e.pay_qr })).s === 410, 'expired cash payment QR rejected');
    ok((await call('GET', '/orders/mine', stu)).d.find(o => o.id === e.id).status === 'expired', 'unpaid cash order auto-expired');

    // cancel within 15 min -> 100% refund (0 fee)
    const cFree = (await call('POST', '/orders', stu, { hall_id: 1, method: 'bkash', items: [{ id: menu1[0].id, qty: 1 }] })).d;
    const rFree = await call('POST', `/orders/${cFree.id}/cancel`, stu);
    ok(rFree.s === 200 && rFree.d.status === 'cancelled' && rFree.d.refund_amount === cFree.total && rFree.d.fee_amount === 0, 'cancel <= 15m gives 100% refund');
    ok((await call('POST', '/admin/scan', srvg, { qr: cFree.receipt_qr })).s === 410, 'cancelled order receipt rejected');

    // cancel after 15 min -> 25% fee deducted, 75% refund
    const cLate = (await call('POST', '/orders', stu, { hall_id: 1, method: 'bkash', items: [{ id: menu1[0].id, qty: 1 }] })).d;
    d2.prepare('UPDATE orders SET paid_at=? WHERE id=?').run(new Date(Date.now() - 20 * 60 * 1000).toISOString(), cLate.id);
    const rLate = await call('POST', `/orders/${cLate.id}/cancel`, stu);
    ok(rLate.s === 200 && rLate.d.status === 'cancelled' && rLate.d.fee_amount === +(cLate.total * 0.25).toFixed(2) && rLate.d.refund_amount === +(cLate.total * 0.75).toFixed(2), 'cancel > 15m deducts 25% fee (75% refund)');

    // 3-hour pickup expiry -> 50% refunded, 50% deducted, QR rejected
    const pExp = (await call('POST', '/orders', stu, { hall_id: 1, method: 'bkash', items: [{ id: menu1[1].id, qty: 1 }] })).d;
    d2.prepare('UPDATE orders SET pickup_expires_at=? WHERE id=?').run(Date.now() - 1000, pExp.id);
    ok((await call('POST', '/admin/scan', srvg, { qr: pExp.receipt_qr })).s === 410, '3h expired pickup QR rejected');
    const pExpRow = (await call('GET', '/orders/mine', stu)).d.find(o => o.id === pExp.id);
    ok(pExpRow.status === 'pickup_expired' && pExpRow.refund_amount === +(pExp.total * 0.5).toFixed(2) && pExpRow.fee_amount === +(pExp.total * 0.5).toFixed(2), 'uncollected > 3h refunds 50%');
    d2.close();

    // permissions
    ok((await call('POST', '/menu', srvg, { name: 'X', price: 5 })).s === 403, 'serving admin cannot edit menu');
    ok((await call('GET', '/admin/history', srvg)).s === 403, 'serving admin cannot see history');
    ok((await call('POST', '/menu', adm, { name: 'X', price: 5 })).s === 200, 'administrative admin can edit menu');
    ok((await call('GET', '/admin/orders', stu)).s === 403, 'student cannot use admin API');

    // day close: cooked < sold rejected, then saved
    const dc = (await call('GET', '/admin/dayclose', adm)).d;
    const first = dc.items.find(i => i.id === menu1[0].id);
    ok(first.sold === 2, 'day close shows sold count');
    ok((await call('POST', '/admin/dayclose', adm, { items: [{ id: first.id, cooked: 1 }] })).s === 400, 'cooked < sold rejected');
    ok((await call('POST', '/admin/dayclose', adm, { items: [{ id: first.id, cooked: 10 }] })).s === 200, 'day close saved');
    const h = (await call('GET', '/admin/history', adm)).d[0];
    const row = h.items.find(i => i.name === first.name);
    ok(row && row.wasted === 8 && h.orders >= 2 && h.cash > 0 && h.bkash > 0, 'history shows cooked/sold/wasted (wasted = cooked - sold) and cash/bkash split');

    // hall isolation for admin: register a Hall 2 admin directly
    const hAdm = await call('POST', '/auth/register', null, { email: 'x@y.com', name: 'x', password: '1234', otp: '1', role: 'admin', hall_id: 2, admin_type: 'serving' });
    ok(hAdm.s === 400, 'register without OTP rejected');

    // forgot password OTP flow
    ok((await call('POST', '/auth/forgot-otp', null, { email: 'student@dining.com', role: 'admin' })).s === 404, 'forgot-otp enforces role');
    ok((await call('POST', '/auth/forgot-otp', null, { email: 'student@dining.com', role: 'student' })).s === 200, 'forgot-otp sends code');
    const d3 = new DatabaseSync(dbFile);
    const otpRow = d3.prepare('SELECT code FROM otps WHERE email=?').get('student@dining.com');
    d3.close();
    ok((await call('POST', '/auth/reset-password', null, { email: 'student@dining.com', otp: '000000', password: 'newpw', role: 'student' })).s === 400, 'reset-password rejects wrong OTP');
    ok((await call('POST', '/auth/reset-password', null, { email: 'student@dining.com', otp: otpRow.code, password: 'newpw', role: 'student' })).s === 200, 'reset-password updates password');
    ok((await call('POST', '/auth/login', null, { email: 'student@dining.com', password: '1234', role: 'student' })).s === 401, 'old password rejected');
    ok((await call('POST', '/auth/login', null, { email: 'student@dining.com', password: 'newpw', role: 'student' })).s === 200, 'new password logs in');
  } catch (err) { fail++; console.error(err); }
  srv.kill();
  try { fs.unlinkSync(dbFile); } catch {}
  console.log(`\n${pass} passed, ${fail} failed`);
  process.exit(fail ? 1 : 0);
})();
