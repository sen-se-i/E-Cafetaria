# Stakeholder Interview Summary (30 Interviews)

- **Total Interviews:** 30 (**5 Admin/Staff** in `admin/` + **25 Students** in `users/`)
- **System Evaluated:** E-Cafetaria v1.3 (Dual Student & Admin Android APKs + Local Node.js/SQLite + Gmail OTP)

## Key Alignment Findings
1. **Separate Student & Admin APKs:** 5/5 staff and 25/25 students preferred dedicated role-specific apps without a front role-picker screen.
2. **Dual Payment Support (Online + Cash 6-Digit Code):** Retaining cash confirmation alongside instant online payment ensures zero exclusion for students without mobile wallets.
3. **Single-Use QR Anti-Sharing:** Counter staff and students strongly validated atomic QR redemption (`410 Already used` on re-scan) to stop screenshot sharing.
4. **Gmail OTP Registration:** Verified email OTP registration prevents spam/fake accounts while keeping onboarding under a minute.
5. **Local PC Server:** Fast response on canteen Wi-Fi with zero cloud cost during pilot operation.

## Top Candidate Features Requested for Next Release (v1.4+)
| Priority | Requested Feature | Raised By |
| :---: | :--- | :--- |
| **1** | **Admin Registration Secret PIN / Invite Code** | Canteen Manager (admin_01) |
| **2** | **Menu Category Filter Chips & Search Bar** | Students (user_01, user_05, user_20) |
| **3** | **Cancel Unpaid Cash Order + Auto-Expiry** | Students (user_02, user_16) |
| **4** | **Auto Stock Counter (Auto Sold-Out at 0)** | Cashier & Students (admin_02, user_14) |
| **5** | **Sound / Push Alert on Order READY & New Queue Item** | Cook & Students (admin_03, user_03, user_15) |
| **6** | **Date-Wise Sales History & CSV Export** | Supervisor (admin_05) |
| **7** | **Live bKash / Nagad Gateway Integration** | Students (user_07) |
