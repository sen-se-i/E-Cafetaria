# Implementation Plan v2 — "SUST Hall Dining System"

Base: Node + SQLite server ([server.js](file:///c:/Users/aritr/Downloads/canteen/server/server.js)) + Flutter app ([app.dart](file:///c:/Users/aritr/Downloads/canteen/app/lib/app.dart)), 2 APK (Student, Admin)। Login/OTP, QR scan, menu, structure আগের মতোই থাকবে।

> [!NOTE]
> v2-তে তোমার comment অনুযায়ী পরিবর্তন: (১) mock bKash page নেই — bKash button চাপলেই payment হয়ে যাবে, (২) Ready/Preparing flow বাদ (খাবার আগেই রান্না করা), (৩) আগে "কত রান্না হবে" ঠিক করা হবে না — দিনের শেষে হিসাব, (৪) আলাদা page/file, (৫) যেকোনো hall-এ order, (৬) interview English।

## 1. কী বদলাবে

| # | Change |
|---|---|
| 1 | Rename → *SUST Hall Dining System* (app title, APK, OTP mail, docs) |
| 2 | ৬টা fixed hall; menu, order, history সব `hall_id` অনুযায়ী আলাদা |
| 3 | Admin registration-এ **Hall** + **Category** (Serving / Administrative) |
| 4 | Admin শুধু নিজের hall-এর data দেখবে (server enforce) |
| 5 | Student-এর hall filter chips; **যেকোনো hall-এ order** করা যাবে |
| 6 | Payment: bKash / Cash QR, ১০ মিনিট expiry |
| 7 | Receipt QR (single-use) + student history |
| 8 | Admin history: দিনশেষে cooked / sold / wasted hisab |
| 9 | Interviews rewrite + user stories + requirement traceability |

Halls: Shah Paran Hall · Bijoy 24 Hall (Male) · Syed Mujtaba Ali Hall (Male) · Ayesha Siddiqa Hall (Female) · Begum Sirajunnesa Chowdhury Hall (Female) · Fatimah Tuz Zahra Hall (Female)

## 2. Database (সহজ রাখা)

```text
halls(id, name, gender_type)                  -- 6 row seed
users(+ hall_id NULL, admin_type NULL)        -- admin: hall_id + 'serving'|'administrative'
menu(+ hall_id)                               -- প্রতি hall-এর নিজস্ব menu/দাম
orders(+ hall_id, method 'bkash'|'cash', expires_at, served_by, confirmed_by,
       status: pending_payment → paid → served | expired)
day_close(id, hall_id, day, menu_item, cooked_qty, sold_qty, wasted_qty, closed_by)
```

- `placed/preparing/ready` status **থাকছে না**। খাবার আগে থেকেই রান্না করা, তাই paid হলেই student receipt নিয়ে গিয়ে খাবার নেবে।
- Fresh schema (পুরনো `canteen.db` backup করে)।
- Hall filter সহজ রাখার নিয়ম: সব query-তে একটাই শর্ত `WHERE hall_id = ?`।
  - Admin: hall আসে login-করা user থেকে (client পাঠায় না → অন্য hall-এর data পাওয়ার উপায় নেই)।
  - Student: menu দেখার সময় `?hall=` param; order-এর সময় body-তে `hall_id`।

## 3. Admin categories

| Action | Serving | Administrative |
|---|---|---|
| Cash payment QR scan → payment confirm | ✅ | ✅ |
| Receipt QR scan → খাবার serve | ✅ | ✅ |
| আজকের paid order-এর list (দেখা) | ✅ | ✅ |
| Menu / price / sold-out toggle | ❌ | ✅ |
| Day close (cooked → wasted hisab) | ❌ | ✅ |
| History / report / CSV | ❌ | ✅ |

- Registration: Email → OTP → name, password, **Hall**, **Category**। Serving staff শুধু payment আর serve-এর কাজ করতে পারবে — server-ও check করবে (শুধু app-এ লুকানো না)।
- **Invite PIN কী?** এখন যে কেউ app-এ গিয়ে "Admin" হিসেবে register করে যেকোনো hall-এর admin হয়ে যেতে পারে — সে তখন cash payment confirm করতে পারবে, sales দেখতে পারবে। তাই প্রতি hall-এর একটা গোপন কোড (যেমন `4821`) থাকবে, যেটা শুধু ওই hall-এর authority admin-দের দেয়। Registration-এর সময় hall বেছে ওই কোড দিলে তবেই account হবে। এতে বাইরের কেউ admin হতে পারবে না। → **recommended, কিন্তু তোমার সিদ্ধান্ত** (নিচে প্রশ্ন)। (nah invite pin rakhar dorkar nei)

## 4. Payment flow

Student checkout: hall + items → **Cash / bKash** বেছে → order তৈরি (`pending_payment`, `expires_at = now + 10 min`)।

**bKash** — আপাতত কোনো mock page নেই:
- "Pay with bKash" button চাপলে সাথে সাথে payment সফল ধরা হবে → `paid` → receipt + receipt QR তৈরি → history-তে জমা।
- Code-এ payment-এর অংশ একটা আলাদা function (`payWithBkash(order)`) তে থাকবে, যাতে পরে real bKash link বসানো সহজ হয়। এখন আর বেশি কিছু বানাচ্ছি না।

**Cash:**
1. Checkout-এ order-এর **Payment QR** দেখায় (১০ মিনিট valid, countdown সহ)।
2. Student cashier-কে টাকা দেয়; **যেকোনো admin** (ওই hall-এর, serving বা administrative) QR scan করলে → `paid`, receipt তৈরি।
3. ১০ মিনিটে scan না হলে order `expired` (auto cancel)।

**Expiry implementation:** server প্রতি ৩০ সেকেন্ডে sweep + প্রতিটা read/scan-এ lazy check। Scan-এ atomic `UPDATE … WHERE status='pending_payment' AND expires_at > now` — server-এর ঘড়িই final।

## 5. Receipt QR — বিশ্লেষণ

**প্রশ্ন:** QR scan করে serve করলে line-এর waiting বাড়বে কি?

| বিষয় | বিশ্লেষণ |
|---|---|
| Scan নিজে | ক্যামেরা + server ≈ **১–২ সেকেন্ড**; খাবার তোলা/বাড়ানোর সময়ের তুলনায় কম। |
| আসল বোতলনেক | (a) প্রতি scan-এ scanner screen বন্ধ হয়ে আবার খোলা (b) student-এর ফোনে app খুলে receipt বের করা (c) দুর্বল Wi-Fi |
| Screenshot/শেয়ার | Single-use + atomic redeem; প্রথম scan জেতে। Scan result-এ **নাম + items** দেখাবো, serving staff মিলিয়ে নেবে। |
| ভুল hall | Receipt hall-bound; অন্য hall-এ scan করলে "Wrong hall"। |

**সিদ্ধান্ত: QR-ই রাখা হবে, line না বাড়াতে ৩টা জিনিস যোগ:**
1. **Continuous scan mode** — scan করে result দেখিয়ে ১ সেকেন্ডে camera আবার তৈরি, screen বন্ধ হয় না।
2. **Fallback ৬ অঙ্কের code** — QR না চললে type করে redeem (একই single-use logic)।
3. Receipt screen full-screen, সর্বোচ্চ brightness, বড় QR।

Alternatives যা বাদ দিয়েছি: rotating/dynamic QR (ধীর net-এ ঝামেলা, single-use-ই যথেষ্ট), offline scan (দুইজন একই receipt নিতে পারত)।

**Receipt lifecycle:** paid → receipt দেখা যায় (app বন্ধ করে খুললেও history-র "Receipt" button-এ) → একবার scan → `served` → receipt আর দেখাবে না, history-তে শুধু record।

## 6. Student history

প্রতিটা order: **Hall · Items (qty × price) · Total · Method · Order time · Paid time · Served time · Status**। Paid-কিন্তু-unserved হলে "Show Receipt" button। Expired order-ও দেখা যাবে ("Expired — not paid")।

## 7. Admin history ও hisab (দিনশেষে)

কত রান্না হবে আগে বলা যায় না, তাই সকালে কোনো target নেই। Menu-তে শুধু available/sold-out toggle (admin হাতে) থাকবে।

**Day close (দিনের একদম শেষে, Administrative admin):**
1. প্রতিটা item-এর জন্য **মোট কত রান্না হয়েছিল** (cooked) লেখে।
2. System paid order থেকে **sold** বের করে দেখায়।
3. **Wasted = cooked − sold** (বেঁচে যাওয়া খাবার) auto হিসাব। Cooked < sold হলে warning ("আবার চেক করো")।
4. Save হলে `day_close` record হয়ে যায়।

**History tab (Administrative only):** date-wise — orders, revenue (cash / bKash আলাদা), item-wise cooked / sold / wasted, কে কত payment confirm ও serve করেছে। CSV export।

## 8. App structure — আলাদা page/file

`app.dart` একটা বড় file; ভেঙে আলাদা page বানাবো (logic একই):

```text
lib/
  main.dart, api.dart
  pages/login_page.dart, register_page.dart
  pages/student/  menu_page.dart (hall chips), checkout_page.dart,
                  history_page.dart, receipt_page.dart
  pages/admin/    scan_page.dart (continuous), orders_page.dart,
                  menu_manage_page.dart, day_close_page.dart, history_page.dart
```
নতুন package লাগবে না (`qr_flutter`, `mobile_scanner` আছে)।

## 9. Interview আপডেট (English)

পুরনো ৩০টা canteen-ভিত্তিক; নতুন করে hall-dining context-এ লিখবো:

- **Students (25):** প্রতিজনের আলাদা সমস্যা, ছয় hall-এর ছাত্রছাত্রী। যেমন: পছন্দের খাবার নেই জানা যায় না · দাম জানা যায় না · অন্য hall-এ আজ কী রান্না জানার উপায় নেই · payment history নেই · অন্যের receipt/টোকেন দিয়ে খাবার নেওয়া · লাইন · ইত্যাদি।
- **Staff (৬):** প্রতি hall থেকে ১ জন — ৩ জন Serving (cashier/server), ৩ জন Administrative (manager/in-charge)। সমস্যা: টাকা না দিয়ে চলে যাওয়া · কত বিক্রি/কত নষ্ট হিসাব নেই · hall-wise আলাদা তথ্য নেই · ইত্যাদি।
- **৩–৪টা সমস্যা ইচ্ছাকৃতভাবে Deferred** (এখন solve হচ্ছে না), যেমন: খাবারের মান/স্বাদ অভিযোগ · monthly meal subscription · real bKash merchant integration · allergy/nutrition তথ্য · seat availability। প্রতিটার কারণ লেখা থাকবে।
- `summary.md` rewrite।

**Traceability** (`interviews/traceability.md`) — কোথা থেকে কী পেলাম দেখানো হবে:

```text
Interview (ID + quote) → Problem → User Story ("As a … I want … so that …")
  → Requirement (FR/NFR + acceptance criteria) → Implementation (screen/endpoint) → Status (Solved / Deferred)
```
Student ও Admin (Serving / Administrative আলাদা) story আলাদা section; কোন requirement কোন কোন interview থেকে এসেছে সেটা প্রতিটার পাশে।

## 10. কাজের ধাপ

1. DB backup + new schema + hall seed + hall-scoped API + admin category check
2. Order/payment backend: expiry, instant bKash, cash-QR confirm, receipt, redeem + code fallback
3. Day close + history/report API + CSV
4. Flutter student: rename, register (home hall), hall chips, checkout, history, receipt
5. Flutter admin: register (hall/category/PIN), category-wise tabs, continuous scan, menu, day close, history
6. Interviews, user stories, requirements, traceability; `documentation.md` / `documentation_bn.md` update
7. API test script (expiry, double-scan, wrong hall, serving-staff permission), APK build → `SUST-Hall-Dining-Student.apk` / `-Admin.apk`

## 11. একটা সিদ্ধান্ত বাকি

**Admin invite PIN রাখবো (প্রতি hall-এর একটা কোড), নাকি এখনকার মতো open registration?** (ব্যাখ্যা §3-তে)। উত্তর না দিলে আমি PIN **রাখবো** (সবচেয়ে নিরাপদ), যা পরে এক লাইনে বন্ধ করা যাবে।

বাকি সব ঠিক হয়ে গেছে: shared server ✅, যেকোনো hall-এ order ✅, English interviews ✅।
