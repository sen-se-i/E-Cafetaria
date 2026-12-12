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
| **3-Hour Meal Reservation (`Booked`)** | Once paid, the meal is reserved for **3 hours** with a live countdown in the Receipt screen. | Lets busy students between classes or late studio sessions pay ahead and collect when free without food running out. | **Students** (guaranteed meal) & **Kitchen** (predictable demand) |
| **Tiered Cancellation & 3h Uncollected Refund** | Free cancel (**100% refund**) within **15 min** of payment; **25% fee (75% refund)** after 15 min; **50% refund (50% kept)** if uncollected after **3 hours**. | Gives students flexibility when schedules change while protecting the hall against late cancellations and unclaimed food waste. | **Students** (fair refunds) & **Hall Budget** (waste protection) |
| **Single-Use Receipt QR + 6-Digit Backup Code** | Paid orders show a Receipt QR (accessible from History even if the app closes) plus a 6-digit backup code; permanently invalidated on 1st serving scan. | Prevents receipt screenshot sharing or double collection, while the 6-digit code keeps lines moving if a camera/QR fails. | **Serving Staff** (no double serving) & **Students** (never lose proof) |
| **Continuous QR Scanner** | Camera stays open after each scan showing green confirmation (student name + items) or red rejection. | Avoids extra taps during peak lunch hours so counter queues move in 1–2 seconds per student. | **Serving Staff** & **Waiting Students** |
| **Student Order History** | Records hall name, items, total, payment method, order time, payment time, status, and any refund/fee. | Helps students track monthly dining spending and show verified meal records for hall dues or scholarships. | **Students** |
| **Day Close & Date-Wise Admin History** | Administrative staff enter total `Cooked` per item at day end; system computes `Sold` and `Wasted = Cooked - Sold`, plus Cash/bKash/Fee totals and per-staff scan counts. | Replaces 30+ minutes of manual evening tallying and gives managers accurate data to reduce next-day food waste. | **Hall Managers & Supervisors** |
| **Local PC Server over Hall Wi-Fi** | Runs on a hall PC with local SQLite storage (`dining.db`). | Works reliably indoors where mobile data is weak and avoids ongoing cloud hosting costs. | **Hall Operations** |

---

## 3. Teacher / Viva Question Bank (Tough & Skeptical Examiner Questions)
*(Blunt, skeptical, "devil's advocate" questions a tough examiner asks to challenge every design choice—just questions, no answers.)*

1. Why did you even put a QR code system in here? What is the point of it? Did anyone even ask you for QR, or did you just add it to look fancy? Paper tokens worked fine for decades!
2. Why did you use Email for login and registration instead of University Registration Number / Student ID? If I want to log in with my student ID without giving my Gmail, why can't I?
3. Why on earth did you build TWO separate apps? Couldn't one app handle both Student and Admin? Are you trying to waste phone storage?
4. Why is your server running on a local PC instead of the cloud? If the hall PC hangs, gets unplugged, or power goes out, the entire dining system dies—did you even think about that?
5. Your "Pay with bKash" button doesn't actually deduct real money from a bKash account! Are you trying to fool the examiner with a fake payment button?
6. Why did you keep Cash at all if this is supposed to be an automated digital system? Keeping cash just brings back the same crowd at the desk!
7. Why does Cash have a 10-minute timer while bKash has no timer? Why create two different rules for two payment buttons?
8. Why should paid food stay reserved for 3 whole hours? After 2–3 hours the rice and curry will go cold or spoil—who wants 3-hour-old cold food?
9. If a student doesn't show up for 3 hours and wastes the hall's food, why are you refunding 50% of their money?! Why not deduct 100% as a penalty?
10. Why is cancellation free for the first 15 minutes? Within those 15 minutes, other hungry students might have seen `Sold out` and walked away—who pays for that lost sale?
11. And why 25% after 15 minutes? Why not 20% or 30% or 50%? Did you just make up 15 minutes, 25%, and 3 hours out of thin air?
12. Why are the food names in Bangla while all the buttons and tabs are in English? Do SUST university students not know English food names, or did you just forget to translate the rest of the app?
13. Why did you split Admins into `Serving` and `Administrative`? Hall dining only has 2 or 3 workers—can't one person handle both?
14. Why can a student from a Male hall order from a Female hall, or vice versa? Have you forgotten how residential halls actually work on campus?
15. What is stopping a student from downloading the Admin app, verifying their own Gmail OTP, and registering themselves as an Admin of Shah Paran Hall to change prices to ৳1?
16. You claim you took 31 interviews, yet all 6 staff interviews are from Bijoy 24 Hall! Do the staff at the other 5 halls have nothing to say, or were you just too lazy to walk there?
17. What if a student's phone battery dies right after paying? Are they supposed to stay hungry because your "smart" app needs a screen?
18. You added a 6-digit backup code for when the QR fails—if a 6-digit code works, why even bother with QR codes and a camera scanner in the first place?!
19. Why can't a student cancel or edit just *one* item in a paid order instead of cancelling the whole order?
20. If a student pays by bKash and wants one extra cup of tea, why do they have to make a brand new order and stand with two tokens?
21. Why does the Admin have to type the `Cooked` quantity at the *end* of the day in `Day Close`? What stops a dishonest manager from typing a lower cooked number to hide wasted food or pocket cash?
22. If the hall manager forgets to do `Day Close` at night, your whole waste report shows "not closed"—doesn't that make the feature useless?
23. What happens if 150 students rush the counter at 1:15 PM and your hall Wi-Fi drops? Everyone will blame your app and break the counter!
24. Why is there no "Forgot Password" button? If a student forgets their password, are they locked out of eating forever?
25. Why is there no food rating or complaint button? If the hall serves half-cooked rice or stale chicken, where does the student complain?
26. Why did you show `Sold out` items on the menu instead of just hiding them? Why tease hungry students with food they can't buy?
27. Why do you save both `Ordered` time and `Paid` time in History? Isn't one timestamp enough?
28. If a student pays Cash to the cashier and the cashier forgets to scan their QR in the rush, the order expires in 10 minutes—then who is responsible for the missing money?
29. What stops a student from ordering 200 plates of `সিঙ্গারা` on Cash, never paying, and blocking the hall's menu for 10 minutes?
30. If a student uses a friend's phone to log in and forgets to log out, their friend can scan their QR and steal their lunch—how is that "secure"?
31. Why didn't you include a monthly meal subscription or prepaid hall card? Every university student eats on a monthly mess, not per-plate!
32. What if the hall computer's clock is wrong by 30 minutes? Does every single timer and refund calculation break?
33. Why did you copy/keep the basic structure from an earlier canteen app (`E-Cafetaria`) instead of designing something completely new from scratch?
34. If a Serving staff member already has a read-only `Orders` list, why can't they just tap a button on the list to mark an order "Served" instead of scanning a QR?
35. Why didn't you make an iOS or Web version? What about students who use iPhones or only have a laptop?
