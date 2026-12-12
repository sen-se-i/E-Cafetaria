# Traceability: Interviews → Problems → User Stories → Requirements → Implementation

How to read this: every interview (31 total: 25 students, 6 hall staff) was analysed for its **main problem**. Each problem became a **user story** ("As a … I want … so that …"). Each story was turned into a testable **requirement** (FR = functional, NFR = non-functional). Each requirement points to the **screen/endpoint** that implements it. Four problems are intentionally **Deferred** (out of scope for this version).

```text
Interview quote → Problem (P-xx) → User Story (US-xx) → Requirement (FR/NFR) → Implementation → Status
```

Hall coverage: students cover all 6 halls (Shah Paran, Bijoy 24, Syed Mujtaba Ali, Ayesha Siddiqa, Begum Sirajunnesa Chowdhury, Fatimah Tuz Zahra). All 6 staff interviews are from **Bijoy 24 Hall** (3 Serving + 3 Administrative).

---

## 1. Student interviews → problems → stories

| Interview | Hall | Problem raised (their words, shortened) | Problem ID | User story | Req. | Status |
|---|---|---|---|---|---|---|
| user_01 Tanvir | Shah Paran | "The item I wanted is already finished. Nobody tells us what is left." | P-01 No live menu/availability | US-S01 As a student, I want to see my hall's menu and sold-out items on my phone so that I do not go for food that is finished. | FR-02 | Solved |
| user_25 Redwan | Shah Paran | "Need to reserve my meal hours before studio ends so dinner does not finish." | P-01, P-21 | US-S01 / US-S11 As a student, I want live availability and 6-hour paid reservation so I can collect dinner after studio. | FR-02, FR-16 | Solved |
| user_02 Sabbir | Bijoy 24 | "I never know the price until I ask the server." | P-02 Unknown prices | US-S02 As a student, I want to see each item's price so that I know what I pay. | FR-02 | Solved |
| user_24 Labiba | Fatimah | "I am told the total only after picking the food." | P-02 | US-S03 As a student, I want to see a running total before paying so that I do not put items back. | FR-04 / FR-05 | Solved |
| user_03 Mahmudul | Syed Mujtaba Ali | "I must walk to another hall or ask a friend to know what they cooked." | P-03 Cannot see other halls | US-S04 As a student, I want to filter by hall and see any hall's menu so that I can choose where to eat. | FR-03 | Solved |
| user_04 Nusrat | Ayesha Siddiqa | "Walking to other halls in the evening is not comfortable." | P-03 | US-S04 | FR-03 | Solved |
| user_18 Tahmina | Fatimah | "I eat with friends in other halls but it is awkward to pay there." | P-04 Cannot order in another hall | US-S05 As a student, I want to order from any hall under my own account so that I can eat with friends. | FR-03 | Solved |
| user_05 Farzana | Begum Sirajunnesa | "Some students eat and leave without paying; honest students get checked." | P-05 Non-payment | US-S06 As a student, I want payment confirmed before I get food so that nobody can leave without paying. | FR-05, FR-07 | Solved |
| user_06 Mim | Fatimah | "I paid cash and later was told I had not paid. No proof." | P-06 No proof of payment | US-S07 As a student, I want an instant digital receipt after paying so that I can prove it. | FR-04, FR-05, FR-07 | Solved |
| user_07 Rakib | Shah Paran | "The paper token gets lost or wet." | P-07 Paper tokens | US-S08 As a student, I want my receipt in the app instead of paper so that I cannot lose it. | FR-07 | Solved |
| user_13 Anik | Shah Paran | "My phone switched off and I had no proof." | P-07 | US-S09 As a student, I want my receipt to reopen from history after I close or restart the app so that I never lose it before eating. | FR-07, FR-08 | Solved |
| user_08 Imran | Bijoy 24 | "A senior took my food using a token he found." | P-08 Shared/stolen receipt | US-S10 As a student, I want each receipt to be usable only once so that nobody else can take my food. | FR-07 | Solved |
| user_09 Shafiul | Syed Mujtaba Ali | "Need to reserve my meal and collect it hours later." | P-21 Meal reservation & cancellation | US-S11 As a student, I want my paid meal reserved for up to 6 hours so that I can collect it when classes end. | FR-04, FR-16, NFR-01 | Solved |
| user_10 Tasnim | Ayesha Siddiqa | "No change for ৳500 notes." | P-10 Cash change problems | US-S12 As a student, I want to pay the exact amount by bKash so that I do not need change. | FR-04 | Solved |
| user_20 Nayeem | Bijoy 24 | "I do not like carrying cash; dining only accepts cash." | P-10 | US-S12 | FR-04 | Solved |
| user_11 Sumaiya | Begum Sirajunnesa | "I cannot remember how much I spent this month." | P-11 No spending record | US-S13 As a student, I want a history of my meals and amounts so that I can track my budget. | FR-08 | Solved |
| user_14 Shawon | Bijoy 24 | "I need to prove where and when I ate for dues/scholarship." | P-11 | US-S14 As a student, I want history to show hall, items, amount, order and payment time so that I can prove my meals. | FR-08 | Solved |
| user_12 Jannatul | Fatimah | "Unpaid cash holds waste food, while paid students need a 6h reservation window." | P-12, P-21 | US-S15 As a student, I want unpaid cash orders to expire in 10 min and paid meals reserved for 6h with fair refunds. | FR-06, FR-16, FR-17 | Solved |
| user_15 Habibur | Syed Mujtaba Ali | "The board mixes snacks, rice and drinks." | P-13 Unorganised menu | US-S16 As a student, I want items grouped by category so that I find food fast. | FR-02 | Solved |
| user_16 Maliha | Ayesha Siddiqa | "Names are in different spellings; first-year girls misread them." | P-14 Language | US-S17 As a student, I want food names in Bangla so that I order the right thing. | NFR-03 | Solved |
| user_17 Rubina | Begum Sirajunnesa | "Anyone can pretend to be a student; fake accounts." | P-15 Fake accounts | US-S18 As a student, I want registration verified by my email so that only real users register. | FR-01, FR-15 | Solved |
| user_19 Arif | Shah Paran | "Hall Wi-Fi is weak; line stalls." | P-16 Slow/unreliable scan | US-S19 As a student, I want my receipt to be checked quickly, with a typed backup code, so the line does not stall. | FR-07, NFR-01 | Solved |
| user_21 Zubayer | Syed Mujtaba Ali | "Same dish, very different quality; nowhere to complain." | **D-01 Food quality feedback** | US-S20 As a student, I want to rate meals and complain about quality. | — | **Deferred** — needs a moderation/feedback process that halls have not defined. |
| user_22 Sadia | Ayesha Siddiqa | "I want to pay once a month for a meal plan." | **D-02 Monthly meal plan** | US-S21 As a student, I want a monthly meal subscription. | — | **Deferred** — requires billing rules and university approval. |
| user_23 Moushumi | Begum Sirajunnesa | "Need fair cancellation/refund rules if class schedule changes; live gateway later." | P-21 / **D-03** | US-S22 As a student, I want free cancel within 15 min (0% fee) and 75% refund after 15 min, plus real bKash gateway later. | FR-17 | Partial (Cancel/refund rules **Solved**; live gateway **Deferred**) |

## 2. Staff interviews → problems → stories

| Interview | Hall / category | Problem raised | Problem ID | User story | Req. | Status |
|---|---|---|---|---|---|---|
| admin_01 Kamrul | Bijoy 24 / Administrative | "Agree to paid meal reservation only with 6h limit (50% fee), 15m free cancel / 25% later fee, and day-end waste tracking." | P-17, P-21 | US-A01 / US-A11 As an administrative admin, I want reservation limits, fee/refund tracking, and day-end waste accounting. | FR-12, FR-16, FR-17 | Solved |
| admin_01 Kamrul | Bijoy 24 / Administrative | "I need sales history by date, cash vs bKash." | P-18 No history | US-A02 As an administrative admin, I want a date-wise history so that I can review sales. | FR-13 | Solved |
| admin_02 Karim | Bijoy 24 / Serving | "Students leave without paying; drawer is short." | P-05 | US-A03 As serving staff, I want to confirm a cash payment by scanning the student's QR so that food is only served after payment. | FR-05 | Solved |
| admin_03 Shahidul | Bijoy 24 / Administrative | "Other halls' data could mix with mine." | P-19 Hall data separation | US-A04 As an admin, I want to see and change only my own hall's data so that halls do not interfere. | FR-09 | Solved |
| admin_03 Shahidul | Bijoy 24 / Administrative | "Anyone could register as admin of my hall." | **D-04 Admin approval / hall PIN** | US-A05 As an admin, I want admin registration to need approval or a hall secret code. | — | **Deferred** — registration is currently open by decision; a hall invite PIN is planned for a later version. |
| admin_04 Rina | Bijoy 24 / Serving | "Same token used twice; I cannot tell who paid." | P-08 | US-A06 As serving staff, I want a receipt valid once, showing student name and items, so that I serve the right person. | FR-07 | Solved |
| admin_04 Rina | Bijoy 24 / Serving | "Scanning must be fast; a typed code if QR fails." | P-16 | US-A07 As serving staff, I want to scan continuously and type a code if needed so that the line keeps moving. | FR-11, NFR-01 | Solved |
| admin_05 Farhana | Bijoy 24 / Administrative | "Adding receipts takes 30+ minutes; no staff accountability." | P-18 | US-A08 As an administrative admin, I want daily totals and per-staff payment/serving counts so that I can verify accounts. | FR-13 | Solved |
| admin_06 Nasrin | Bijoy 24 / Serving | "One shared screen; I touch menu and prices." | P-20 Role separation | US-A09 As serving staff, I want only payment and serving functions so that I cannot change menu or see reports. | FR-10 | Solved |
| admin_06 Nasrin | Bijoy 24 / Serving | "Unpaid cash orders clutter my list." | P-12 | US-A10 As serving staff, I want unpaid cash orders to expire after 10 minutes so that my list stays clean. | FR-06 | Solved |

---

## 3. Requirements and where they come from

| Req. | Requirement (with acceptance criteria) | Came from stories | Interviews | Implementation |
|---|---|---|---|---|
| FR-01 | Registration with email, name, password and **hall** (admins also choose category). Acceptance: cannot register without a hall. | US-S18 | user_17 | `POST /auth/register`, `login_page.dart` |
| FR-02 | Each hall has its own menu (grouped by category) with price and sold-out status. | US-S01, S02, S16 | user_01, 02, 15, 25 | `GET /menu?hall=`, `menu_page.dart` |
| FR-03 | Student can filter by any of the 6 halls and place an order for any hall. Acceptance: ordering an item from another hall's menu is rejected. | US-S04, S05 | user_03, 04, 18 | hall chips in `menu_page.dart`; `POST /orders` |
| FR-04 | bKash payment at checkout; payment completes and the receipt is created at once. | US-S03, S07, S11, S12 | user_06, 09, 10, 20, 24 | `checkout_page.dart`, `POST /orders` (method `bkash`) |
| FR-05 | Cash payment: a payment QR is shown; any admin of that hall scanning it confirms payment and creates the receipt. | US-S06, S07, A03 | user_05, 06; admin_02 | `receipt_page.dart`, `POST /admin/scan` |
| FR-06 | Unpaid **Cash QR** orders expire automatically after **10 minutes** (bKash has no payment QR timer); a countdown is shown. | US-S15, A10 | user_12; admin_02, 06 | `expireOrders()` in `server.js`, `receipt_page.dart` |
| FR-07 | Receipt has a **single-use QR** (and a 6-digit backup code), visible until scanned by the serving staff, also from history after closing the app. After scanning it cannot be shown again. | US-S06–S10, S19, A06 | user_05–08, 13, 19; admin_04 | `receipt_qr` in `/orders/mine`, `POST /admin/scan` |
| FR-08 | History shows hall, items, total, method, order time, payment time, status, and any refund/deducted fee. | US-S09, S13, S14 | user_11, 13, 14 | `history_page.dart`, `GET /orders/mine` |
| FR-09 | An admin only sees and changes data of their own hall (enforced by the server). | US-A04 | admin_03 | `hall_id` from login user in every admin query |
| FR-10 | Admin categories: **Serving** (scan payment, serve food) and **Administrative** (also menu, day close, history). Server rejects serving staff on administrative functions. | US-A09 | admin_06, admin_02 | `adminType` check in `server.js`; `admin_home.dart` |
| FR-11 | Scanner stays open for consecutive scans; code can be typed if QR fails. | US-A07 | admin_04 | `scan_page.dart` |
| FR-12 | Day closing: enter total cooked per item; sold is counted from orders; wasted = cooked − sold. Cooked < sold is rejected. | US-A01 | admin_01 | `day_close_page.dart`, `POST /admin/dayclose` |
| FR-13 | Date-wise history: orders, revenue, cash vs bKash, cooked/sold/wasted, staff activity. | US-A02, A08 | admin_01, 05 | `history_page.dart` (admin), `GET /admin/history` |
| FR-14 | Administrative admins manage the menu, prices and sold-out toggle of their hall. | US-S01 | user_01, 25 | `menu_manage_page.dart` |
| FR-15 | Email verification code (OTP) at registration. | US-S18 | user_17 | `/auth/send-otp` |
| FR-16 | Paid meals stay **booked/reserved for 6 hours** (`pickup_expires_at`). If not collected within 6 hours, order expires (`pickup_expired`) with **50% refunded** and **50% deducted**. | US-S11, A11 | user_09, 25; admin_01–03 | `expireOrders()` in `server.js`, `receipt_page.dart` |
| FR-17 | Student order cancellation: free (**100% refund**, 0% fee) within **15 minutes** of payment; **25% fee deducted (75% refund)** after 15 minutes. | US-S22, A11 | user_23; admin_01, 03 | `POST /orders/:id/cancel`, `receipt_page.dart`, `history_page.dart` |
| NFR-01 | Receipt scan completes in about 1–2 seconds; the scanner needs no extra taps. | US-S11, S19, A07 | user_09, 19; admin_04 | continuous scanner, server-side atomic redeem |
| NFR-02 | One shared server for all six halls. | — (design decision) | — | `server.js` |
| NFR-03 | Item names shown in Bangla. | US-S17 | user_16 | menu seed |

## 4. Problems we deliberately did **not** solve (Deferred)

| ID | Problem | Raised by | Why not now |
|---|---|---|---|
| D-01 | Food quality feedback / complaints | user_21 | Needs moderation and responsibility rules from halls |
| D-02 | Monthly meal plan / subscription | user_22 | Needs billing rules and university approval |
| D-03 | Live bKash merchant gateway integration | user_23 | Needs bKash merchant credentials; reservation cancellation & refund calculation are already implemented in-app |
| D-04 | Admin approval / hall invite PIN | admin_03 | Registration is open for now by decision; planned for a later phase |
