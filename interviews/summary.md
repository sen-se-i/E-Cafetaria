# Stakeholder Interview Summary — SUST Hall Dining System

- **Total interviews:** 31 — 25 students (`users/`) and 6 hall staff (`admin/`: 3 Serving, 3 Administrative).
- **Coverage:** students cover all 6 halls (Shah Paran, Bijoy 24, Syed Mujtaba Ali, Ayesha Siddiqa, Begum Sirajunnesa Chowdhury, Fatimah Tuz Zahra). All 6 staff interviews are from **Bijoy 24 Hall** (3 Serving, 3 Administrative).
- **Method:** each person describes a *different* main problem. See [traceability.md](traceability.md) for the full chain Interview → Problem → User Story → Requirement → Implementation.

## Vision (problem statement)

Previously students came to the dining hall, saw the food, paid and took it. This gave rise to problems: students arrive and the food they want is gone, some leave without paying, nobody knows prices or what other halls cooked, busy students want paid meals reserved, and at the end of the day staff cannot say how much was sold or wasted. The new system keeps the login, payment and app structure of the E-Cafetaria and adds 6 halls, Serving vs. Administrative admin categories, bKash/Cash QR payment (10-minute timer on Cash only), 6-hour meal reservation with tiered cancellation/refund rules, single-use receipt QR, history and day-end accounting.

## Problems → status

| # | Problem | Solved by |
|---|---|---|
| P-01 | No live menu / availability | Hall menu with sold-out toggle |
| P-02 | Unknown prices / total | Prices + running total |
| P-03 / P-04 | Cannot see or order from other halls | Hall filter; order from any hall |
| P-05 | Leaving without paying | Pay first; cashier scan confirms |
| P-06 / P-07 | No proof, lost paper token | Digital receipt, kept in history |
| P-08 | Shared / reused receipt | Single-use receipt QR |
| P-09 / P-10 | Queues, no change | bKash from phone |
| P-11 | No spending / meal record | Student history |
| P-12 | Held unpaid cash orders | 10-minute payment window (Cash QR only) |
| P-13 / P-14 | Messy menu, language | Categories, Bangla names |
| P-15 | Fake accounts | Email OTP |
| P-16 | Slow scanning | Continuous scan + backup code |
| P-17 / P-18 | No sales and waste accounting | Day close + admin history |
| P-19 | Hall data separation | Hall-scoped admin |
| P-20 | Role separation | Serving vs Administrative |
| P-21 | Meal reservation & late/unclaimed cancellation fairness | 6h paid reservation (50% refund if unclaimed > 6h); free cancel ≤ 15m, 25% fee > 15m |

## Deferred (not solved in this version)

| ID | Problem | Raised by |
|---|---|---|
| D-01 | Food quality feedback | user_21 |
| D-02 | Monthly meal plan | user_22 |
| D-03 | Real bKash merchant API gateway | user_23 |
| D-04 | Admin approval / hall invite PIN | admin_03 |
