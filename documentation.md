# SUST Hall Dining System — System & Technical Documentation

> Evolved from the E-Cafetaria project. Login (email + OTP), payment idea, single-use QR and the two-app structure (Student + Admin) are kept. Halls, admin categories, bKash/cash QR payments, history and day-end accounting are new.

## 1. Vision / Problem

Previously a student came to the hall dining, saw the food, paid and took it. Problems: students arrive and the food they want is gone; some leave without paying; nobody knows prices or what the other five halls cooked; at day end nobody knows how much was cooked, sold and wasted. See `interviews/` (31 interviews) and `interviews/traceability.md` (Interview → Problem → User Story → Requirement → Implementation).

Halls: Shah Paran Hall · Bijoy 24 Hall (Male) · Syed Mujtaba Ali Hall (Male) · Ayesha Siddiqa Hall (Female) · Begum Sirajunnesa Chowdhury Hall (Female) · Fatimah Tuz Zahra Hall (Female).

## 2. Applications

| App | Users | Purpose |
|---|---|---|
| **SUST Hall Dining** (Student) | Students | Choose hall, order, pay (bKash / cash QR), receipt QR, history |
| **SUST Hall Dining Admin** | Hall staff | Serving: scan payment & receipt QR. Administrative: also menu, day closing, history |

### Student flow
1. Register (email OTP, name, **home hall**) or log in.
2. Hall chips at the top of the Menu: any of the 6 halls can be chosen and ordered from.
3. Checkout → **Pay with bKash** (paid at once, receipt created) or **Pay Cash** (payment QR shown with a **10-minute** countdown).
4. Cash: the student gives the money to a cashier; any admin of that hall scans the payment QR → paid → receipt created. If nobody scans within 10 minutes the order is cancelled.
5. **Receipt** = single-use QR + 6-digit backup code. It stays available (also from History, even after closing the app) until the serving staff scans it. After that it is not shown again; History keeps the record.
6. **History**: hall, items, total, method, order time, payment time, status.

### Admin flow
| Function | Serving | Administrative |
|---|---|---|
| Today's orders (view) | ✅ | ✅ |
| Scan: confirm cash payment / serve receipt (continuous scanner + typed code fallback) | ✅ | ✅ |
| Menu, prices, sold-out | ❌ | ✅ |
| Day closing (cooked → sold → wasted) | ❌ | ✅ |
| History (date-wise sales, cash/bKash, cooked/sold/wasted, staff activity) | ❌ | ✅ |

An admin chooses **hall** and **category** at registration and only sees that hall's data (enforced by the server).

**Day closing:** the cooked amount cannot be known in advance, so at the end of the day the administrative admin enters the total cooked per item. The system counts sold items from paid orders; **wasted = cooked − sold**. Cooked < sold is rejected.

## 3. Receipt QR design decision (waiting time analysis)

Scanning takes about 1–2 seconds, far less than serving food. The real delays are re-opening the scanner after each scan, bad network, and phones. Mitigations: continuous scanner (never closes between students), 6-digit backup code, full-screen QR, atomic server-side single-use redeem, hall-bound receipts (wrong hall → rejected), and the student name/items shown to the scanner. Rotating QR and offline scanning were rejected (complexity / double-use risk).

## 4. Architecture

- Server: Node.js 22+ (built-in `node:sqlite`) + nodemailer; one shared server for all halls (`server/server.js`, DB file `server/dining.db`).
- Apps: Flutter (flavors `student` and `admin`), packages `http`, `qr_flutter`, `mobile_scanner`, `shared_preferences`.
- Code layout: `app/lib/main.dart`, `common.dart`, `api.dart`, `pages/login_page.dart`, `pages/student/*` (menu, checkout, receipt, history), `pages/admin/*` (orders, scan, menu, day close, history).

## 5. Database

```text
halls(id, name, gender_type)
users(id, email, name, role, salt, hash, hall_id, admin_type)      -- admin_type: serving | administrative
menu(id, hall_id, name, category, price, available)
orders(id, user_id, hall_id, day, token_no, code, items, total, method, status, secret, expires_at,
       created_at, paid_at, served_at, confirmed_by, served_by)    -- status: pending_payment | paid | served | expired
day_close(hall_id, day, menu_id, item_name, cooked, sold, wasted, closed_by)
sessions, otps
```

## 6. REST API

| Method | Path | Who | Notes |
|---|---|---|---|
| GET | `/halls` | public | 6 halls |
| POST | `/auth/send-otp`, `/auth/register`, `/auth/login` | public | register needs `hall_id` (+ `admin_type` for admins) |
| GET | `/menu?hall=ID` | student/admin | admin always gets own hall |
| POST/PUT/DELETE | `/menu`, `/menu/:id` | administrative | own hall only |
| POST | `/orders` | student | `{hall_id, method: bkash\|cash, items}`; bKash is paid at once |
| GET | `/orders/mine` | student | history; includes `receipt_qr`/`pay_qr` while valid |
| POST | `/admin/scan` | admin | `{qr}` (payment or receipt) or `{code}` (6-digit, serve) |
| GET | `/admin/orders` | admin | today's orders of own hall |
| GET/POST | `/admin/dayclose` | administrative | cooked / sold / wasted |
| GET | `/admin/history?days=N` | administrative | date-wise history |

## 7. Run & build

```powershell
cd server; npm install; node server.js          # start server (port 3000)
node test.js                                    # API flow tests (25 checks)
cd ..\app
flutter build apk --release --flavor student --dart-define=APP_ROLE=student
flutter build apk --release --flavor admin   --dart-define=APP_ROLE=admin
```

Gmail OTP: copy `server/.env.example` to `server/.env`. Without it, OTP codes are printed in the server console.

Demo accounts (seeded, Shah Paran Hall): `admin@dining.com / admin123` (administrative), `serving@dining.com / serve123` (serving), `student@dining.com / 1234`.

## 8. Not included (deferred)

Food quality feedback · monthly meal plan · refunds and a real bKash merchant gateway (bKash step currently confirms payment inside the app; replace the bKash branch in `POST /orders`) · admin approval / hall invite PIN (admin registration is open for now).
