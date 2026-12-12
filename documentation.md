# SUST Hall Dining System — System & Stakeholder Documentation

| Field | Details |
| :--- | :--- |
| **System Name** | SUST Hall Dining System |
| **Document Type** | System Rationale, Feature Specification & Viva Question Bank |
| **Target Users** | University Hall Students & Hall Dining Staff (Serving & Administrative) |
| **Platforms** | Two Android Applications (`SUST Hall Dining` & `SUST Hall Dining Admin`) + Local Node.js/SQLite Server |
| **Halls Supported** | Shah Paran Hall, Bijoy 24 Hall, Syed Mujtaba Ali Hall, Ayesha Siddiqa Hall, Begum Sirajunnesa Chowdhury Hall, Fatimah Tuz Zahra Hall |

---

## 1. System Overview & Core Problem

Previously, hall dining operated manually: students walked to a hall without knowing what was cooked or still available, checked unclear prices, stood in a billing line, paid cash, carried paper tokens to a second serving line, and sometimes lost tokens or left without paying. At the end of the day, hall staff had no accurate record of total sales, cash vs. mobile payments, or how much food was cooked versus sold and wasted.

**SUST Hall Dining System** replaces this manual process with a dual-app mobile workflow tailored to 6 residential halls, supporting both **bKash** and **Cash**, meal reservation with fair cancellation/refund rules, single-use QR verification, and day-end waste accounting.

---

## 2. Features, Design Rationale & Who Benefits

| System / Feature | What It Does | Why It Was Implemented | Who Benefits |
| :--- | :--- | :--- | :--- |
| **Two Separate Apps (`Student` & `Admin`)** | Students install `SUST Hall Dining`; staff install `SUST Hall Dining Admin`. No front role-picker screen. | Eliminates accidental navigation into wrong screens, keeps the UI minimal, and prevents students from seeing admin tools. | **Students & Hall Staff** (faster, clutter-free daily use) |
| **6-Hall Selection & Filtering** | Students can browse menus and order from any of the 6 halls; Admins are strictly scoped to their own hall. | Students often want to check what other halls cooked or eat with friends in another hall, while hall staff must never accidentally view or alter another hall's prices or orders. | **Students** (cross-hall visibility) & **Hall Admins** (data isolation) |
| **Serving vs. Administrative Admin Categories** | During registration, staff choose `Serving` (QR payment confirmation + food serving only) or `Administrative` (also Menu, Day Close, History). | Prevents busy counter/serving staff from accidentally changing food prices or accessing financial reports during rush hours. | **Serving Staff** (simple 1-screen focus) & **Managers** (accountability) |
| **Live Categorized Menu in Bangla + Sold-Out Toggle** | Displays items grouped by category (`দুপুরের খাবার`, `নাস্তা`, `পানীয়`) with exact Taka prices and live `Sold out` state. | Solves unclear pricing, spelling confusion for first-year students, and wasted trips when meals run out. | **Students** (no wasted trips) & **Cashiers** (fewer price questions) |
| **Gmail OTP Account Registration** | Requires a 6-digit OTP sent to the user's real email before creating a Student or Admin account. | Stops fake or prank accounts from flooding halls with bogus orders. | **Hall Management** & **Genuine Students** |
| **Dual Payment: bKash & Cash QR** | Students choose `Pay with bKash` (instant payment, no countdown) or `Pay Cash` (generates a Payment QR valid for **10 minutes** for cashier scan). | Accommodates students without mobile wallet balance while preventing unpaid cash orders from holding food indefinitely for no-shows. | **All Students** (inclusive) & **Cashiers** (fast 1-scan cash confirmation) |
| **6-Hour Meal Reservation (`Booked`)** | Once paid, the meal is reserved for **6 hours** with a live countdown in the Receipt screen. | Lets busy students between classes or late studio sessions pay ahead and collect when free without food running out. | **Students** (guaranteed meal) & **Kitchen** (predictable demand) |
| **Tiered Cancellation & 6h Uncollected Refund** | Free cancel (**100% refund**) within **15 min** of payment; **25% fee (75% refund)** after 15 min; **50% refund (50% kept)** if uncollected after **6 hours**. | Gives students flexibility when schedules change while protecting the hall against late cancellations and unclaimed food waste. | **Students** (fair refunds) & **Hall Budget** (waste protection) |
| **Single-Use Receipt QR + 6-Digit Backup Code** | Paid orders show a Receipt QR (accessible from History even if the app closes) plus a 6-digit backup code; permanently invalidated on 1st serving scan. | Prevents receipt screenshot sharing or double collection, while the 6-digit code keeps lines moving if a camera/QR fails. | **Serving Staff** (no double serving) & **Students** (never lose proof) |
| **Continuous QR Scanner** | Camera stays open after each scan showing green confirmation (student name + items) or red rejection. | Avoids extra taps during peak lunch hours so counter queues move in 1–2 seconds per student. | **Serving Staff** & **Waiting Students** |
| **Student Order History** | Records hall name, items, total, payment method, order time, payment time, status, and any refund/fee. | Helps students track monthly dining spending and show verified meal records for hall dues or scholarships. | **Students** |
| **Day Close & Date-Wise Admin History** | Administrative staff enter total `Cooked` per item at day end; system computes `Sold` and `Wasted = Cooked - Sold`, plus Cash/bKash/Fee totals and per-staff scan counts. | Replaces 30+ minutes of manual evening tallying and gives managers accurate data to reduce next-day food waste. | **Hall Managers & Supervisors** |
| **Local PC Server over Hall Wi-Fi** | Runs on a hall PC with local SQLite storage (`dining.db`). | Works reliably indoors where mobile data is weak and avoids ongoing cloud hosting costs. | **Hall Operations** |

---

## 3. Teacher / Viva Question Bank
*(Non-technical questions focused on system thinking, design decisions, user cases, real-world scenarios, and security.)*

### A. System Purpose & Architecture Decisions
1. Why did you decide to build two separate mobile applications for Students and Admins instead of one single app with a role-selection screen?
2. Why was a local server hosted on a hall computer chosen over a cloud-hosted server? What trade-offs does this introduce if a student wants to order from outside the campus Wi-Fi?
3. Why did you include six separate residential halls under one shared backend instead of building six independent systems?
4. Why does the system store food names in Bangla while keeping navigation and action labels in English?
5. Why is the "Day Close" feature designed so managers enter the cooked quantity at the *end* of the day rather than at the start of the morning?
6. Which real-world problems raised during your user interviews did you deliberately leave out of this version, and why?

### B. Design & User Experience (UX)
7. Why are menu items grouped into categories with a live `Sold out` label instead of hiding finished items completely from the list?
8. Why does the student's receipt remain accessible from the History tab even after closing and reopening the app?
9. Why did you include a 6-digit backup code alongside the QR code on the receipt screen?
10. Why does the Admin scanner stay open continuously after each scan instead of closing back to the home screen?
11. How does the interface prevent a student from accidentally ordering items from two different halls in a single cart?
12. Why did you choose a minimal layout with only essential tabs rather than adding dashboards, charts, or extra settings on every screen?

### C. User Cases & Role Separation
13. Why are Admin accounts split into **Serving** and **Administrative** categories, and what could go wrong if both had the same permissions?
14. Why are students allowed to browse and order from *any* of the six halls, whereas an Admin can only view and manage *their own* hall?
15. How does the system ensure accountability when multiple Serving staff members confirm cash payments and hand out meals during the same shift?
16. What information does a student's Order History preserve, and why are timestamps for *both* ordering and payment stored separately?
17. How does the Day Close report help a Hall Manager plan the next day's cooking quantities?

### D. Real-World User Scenarios & Edge Cases
18. What happens if a student places a Cash order and then forgets to go to the cashier desk, or changes their mind before paying?
19. Why does the 10-minute payment time limit apply **only** to Cash QR orders and not to bKash orders?
20. A student pays for lunch at 12:00 PM so their meal is reserved, but gets stuck in a lab and arrives at 4:30 PM. How does the system handle this?
21. What happens if the same student arrives at 6:30 PM (after 6 hours) to collect their paid meal? Why is 50% refunded instead of 0% or 100%?
22. Why is order cancellation free within the first 15 minutes after payment, while cancelling after 15 minutes deducts 25%?
23. What happens if a student's phone battery dies right after paying by bKash or Cash at the desk? How can they still claim their food?
24. How does the system handle a scenario where a hall runs out of an item *while* an unpaid cash student is still walking toward the cashier?
25. What happens if a cashier tries to enter a cooked quantity at Day Close that is lower than the number of plates already sold? Why should the system block that?
26. How does the system handle a student who wants to eat at a friend's hall without having to register a second account?
27. Since the current bKash option simulates instant payment without a live merchant gateway, what real-world scenario could fail if deployed as-is without integrating a real gateway?

### E. Security, Fraud Prevention & Integrity
28. How does the system prevent a student from taking a screenshot of their paid QR receipt and sending it to a friend so both can collect food?
29. What stops a student from eating first and walking away without paying under the new workflow?
30. What prevents a student from showing an *unpaid* Cash Payment QR at the food serving counter instead of the cashier desk?
31. What prevents an Admin from Hall A from scanning or confirming a student's order that was placed for Hall B?
32. How does the system stop outsiders or pranksters from creating dozens of fake student accounts to flood a hall with orders?
33. Currently, any user with the Admin app and a valid email OTP can register as an Admin of a hall. What security risk does this create, and how would you fix it in the next version?
34. Why should a cancelled, expired, or already-served order's QR code immediately stop working on the server rather than relying only on hiding it in the phone app?
35. What happens if a Serving staff member tries to open menu-editing or daily sales history screens? How is that restriction enforced?
