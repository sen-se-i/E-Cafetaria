# E-Cafetaria — System & Technical Documentation

| Field | Details |
| :--- | :--- |
| **System Name** | E-Cafetaria (Automated Canteen Management System) |
| **Document Type** | Stakeholder & Technical System Specification |
| **Current Version** | **v1.3** |
| **Date** | December 5, 2026 |
| **Target Platform** | Android (Flutter Dual-APK Release) & Local Node.js Server |
| **Database Engine** | SQLite (`node:sqlite`, local file storage) |
| **Status** | Production Prototype — Ready for Stakeholder Review & Pilot |

---

## 1. Executive Summary

**E-Cafetaria** digitizes and automates institutional canteen operations to eliminate manual billing bottlenecks, printed paper receipts, and counter congestion. Students browse live menus and place orders directly from their smartphones using either **Online Payment** or **Cash at Desk**. Upon payment confirmation, the system issues a **cryptographically unique, single-use QR receipt** that prevents unauthorized sharing or duplicate food collection.

Following stakeholder review, the system has evolved into a **dual-application architecture** comprising two dedicated, visually consistent Android applications—one for **Students** (`E-Cafetaria`) and one for **Canteen Administrators/Staff** (`E-Cafetaria Admin`)—communicating with a lightweight, zero-dependency local backend server.

---

## 2. Problem Statement & Automated Solution

### 2.1 Comparison: Legacy Manual Process vs. E-Cafetaria

| Stage | Legacy Manual Workflow | E-Cafetaria Automated Workflow |
| :--- | :--- | :--- |
| **Menu Discovery** | Student walks up to a physical wall chart to check availability. | Live digital menu with real-time pricing and `Sold out` indicators on the student's phone. |
| **Ordering & Billing** | Student verbally states items to a desk attendant, pays cash, and waits for a printed paper receipt. | Student selects items in-app and chooses **Pay Online** (instant confirmation) or **Pay Cash** (6-digit order code verified in one tap by Admin). |
| **Queue & Preparation** | Student joins the counter line and hands over the paper token before food preparation begins. | Paid orders appear immediately on the Admin/Kitchen live queue with daily sequential token numbers (`#1`, `#2`, ...). |
| **Order Readiness** | Student stands in line waiting without knowing preparation status. | Real-time status progression (`Placed` → `Preparing` → `READY`) with in-app notification when ready. |
| **Food Handover & Fraud Control** | Paper receipts can be lost, misplaced, or visually misread. | **Single-use QR code** scanned by Admin at handover; server atomically invalidates the QR after the first scan so screenshots cannot be reused. |
| **Daily Accounting** | Manual tallying of cash and paper stubs at day's end. | Automated daily sales summary with order count, Cash total, and Online total. |

### 2.2 End-to-End Operational Flow

```mermaid
flowchart LR
    A["Student: Browse Menu and Place Order"] --> B{"Payment Method"}
    B -- "Pay Online" --> D["Paid Instantly and Single-Use QR Issued"]
    B -- "Pay Cash" --> C["6-Digit Code Shown to Cashier/Admin"]
    C --> C2["Admin Confirms Cash Receipt"]
    C2 --> D
    D --> E["Order Enters Admin Live Queue"]
    E --> F["Admin Marks: Preparing to READY"]
    F --> G["Student Shows QR at Counter"]
    G --> H["Admin Scans QR -> Verified and Redeemed"]
    H --> I["Order Delivered (QR Permanently Invalidated)"]
```

---

## 3. Version History & Release Notes

This section records the iterative releases and stakeholder-driven patches delivered during development.

| Version | Release Label | Key Changes & Rationale |
| :--- | :--- | :--- |
| **v1.0** | **Initial Baseline Release** | Delivered the core end-to-end E-Cafetaria prototype: local Node.js + SQLite backend (`server.js`), minimal Android APK (`E-Cafetaria`), front-screen role selector (`Student` / `Admin`), digital menu, Cash (6-digit code) & Online payment flows, live order queue, single-use QR generation/redemption, menu management, and daily sales reporting. Removed non-Android build targets for a minimal footprint. |
| **v1.1** | **Stakeholder Patch — Account Creation** | **Change requested during stakeholder review:** Enabled self-service **Create account** registration for **both Student and Admin** users (previously restricted to Students only). Updated `POST /auth/register` in the backend to persist role-bound accounts (`student` or `admin`) securely in SQLite with salted password hashes. |
| **v1.2** | **Dual-APK Split Release** | **Operational separation:** Split the single unified app into two independent Android APKs built from a single codebase using Android product flavors (`student` and `admin`). Removed the front role-selection screen completely so each APK opens directly to its dedicated Login/Register screen while maintaining an identical, minimal user interface. Both APKs have distinct package IDs and can be installed side-by-side on the same device. |
| **v1.3** | **Email OTP Verification (Current)** | **Verified registration via Gmail SMTP:** Added 2-step email OTP verification (`POST /auth/send-otp` + `POST /auth/register`) for both Student and Admin account creation using `nodemailer` and a configurable Gmail App Password (`server/.env`). OTPs expire after 10 minutes with a 5-attempt limit and console fallback for offline testing. |

---

## 4. System Architecture & Technology Stack

```mermaid
graph TD
    subgraph ClientTier ["Android Client Tier (Flutter)"]
        SApp["E-Cafetaria Student APK (com.canteen.canteen_app.student)"]
        AApp["E-Cafetaria Admin APK (com.canteen.canteen_app.admin)"]
    end

    subgraph Network ["Local Network or USB Transport"]
        HTTP["HTTP JSON REST API (Wi-Fi LAN or ADB Reverse :3000)"]
    end

    subgraph BackendTier ["Local Server Tier (Node.js 22+)"]
        API["server.js - Zero-Dependency HTTP Server (Auth, Role Guard, Atomic QR Redeem)"]
        DB[("canteen.db - Built-in SQLite Database")]
    end

    SApp --> HTTP
    AApp --> HTTP
    HTTP --> API
    API --> DB
```

### Technology Stack

| Layer | Technology | Rationale |
| :--- | :--- | :--- |
| **Mobile Frontend** | Flutter (Dart, Material 3) | Single clean codebase producing both native Android release APKs via product flavors (`student`, `admin`). |
| **QR Generation & Scanning** | `qr_flutter`, `mobile_scanner` | Reliable client-side QR rendering and fast native camera scanning on Android. |
| **Local Storage (Phone)** | `shared_preferences` | Stores only the configurable Server URL on-device; zero sensitive order or credential data stored locally. |
| **Backend Server** | Node.js 22+ (`http`, `crypto`, `node:sqlite`) | Zero external `npm` dependencies, instant local startup, easy maintenance on any canteen PC. |
| **Database** | SQLite (`server/canteen.db`) | File-based ACID-compliant relational storage supporting atomic updates for single-use QR redemption. |

---

## 5. Application Capabilities & User Guide

### 5.1 Student Application (`E-Cafetaria`)
- **Authentication:** Opens directly to the Student Login screen (`Email` + `Password`) with a **Create account** option (`Name`, `Email`, `Password`). Admin accounts are rejected if attempted here.
- **Menu Tab:** Displays categorized food items (`Meals`, `Snacks`, `Drinks`) with prices and real-time availability. Unavailable items appear greyed out as `Sold out`.
- **Checkout:** Tapping **Order** opens a payment choice:
  - **Pay Online:** Immediately marks the order paid and issues a Token `#` and one-time QR code.
  - **Pay Cash:** Issues a Token `#` and a **6-digit numeric code** to show at the cash desk. Once Admin confirms cash receipt, the one-time QR code automatically appears on the student's screen.
- **Orders Tab:** Polls every 3 seconds for live status updates (`Pay Cash`, `Placed`, `Preparing`, `READY`, `Delivered`). Highlights ready orders in green and displays a notification banner.

### 5.2 Admin Application (`E-Cafetaria Admin`)
- **Authentication:** Opens directly to the Admin Login screen (`Email` + `Password`) with **Create account** support. Student accounts are rejected if attempted here.
- **Orders Tab & QR Scanner:**
  - Displays all active/unredeemed orders for the current day.
  - Unpaid cash orders display their 6-digit code (`CASH 123456`) and a **Confirm ৳...** button.
  - Paid orders provide one-tap **Preparing** and **Ready** status transitions.
  - Floating **Scan QR** button launches the camera scanner to validate and deliver ready orders.
- **Menu Tab:** Lists all menu items with an instant **Availability Switch** (Available / Sold out), tap-to-edit/delete dialog, and `+` button to add new items.
- **Sales Tab:** Displays today's real-time total revenue, paid order count, and Cash vs. Online breakdown.

---

## 6. Security & Anti-Fraud Mechanism (Single-Use QR)

To prevent students from sharing a screenshot of a paid QR receipt with someone else to claim food twice, the backend enforces strict server-side validation and atomic single-use redemption:

```mermaid
sequenceDiagram
    participant S as Student App
    participant API as Local Server
    participant DB as SQLite DB
    participant A as Admin App

    S->>API: POST /orders (paid)
    API->>DB: Store order with 128-bit random qr_secret, redeemed=0
    API-->>S: Return QR payload "order_id.qr_secret"

    Note over A,S: First Scan at Counter (Valid)
    A->>API: POST /redeem { qr }
    API->>DB: Verify secret, paid=1, status='ready', redeemed=0
    API->>DB: UPDATE orders SET redeemed=1, status='delivered' WHERE id=? AND redeemed=0
    DB-->>API: 1 row updated
    API-->>A: 200 OK - Green Checkmark and Item List

    Note over A,S: Second Scan or Shared Screenshot (Blocked)
    A->>API: POST /redeem { qr }
    API->>DB: Check order -> redeemed == 1
    API-->>A: 410 Gone - Red "Rejected: Already used"
```

### Additional Security Controls
- **Password Security:** Passwords are never stored in plain text. Each user gets a unique random 8-byte hex salt and a 32-byte `scrypt` key derivation hash (`crypto.scryptSync`).
- **Role-Bound Authentication:** Every login request validates that the user's database `role` strictly matches the application's built-in `APP_ROLE` (`student` vs `admin`).
- **Session Tokens:** Authenticated API calls require a 192-bit random Bearer session token verified against the `sessions` table.
- **QR Concealment:** Once `redeemed = 1`, the server stops returning the `qr` field in `GET /orders/mine`, immediately removing the QR code from the student's screen.

---

## 7. Database Design & Data Storage

All persistent application data is stored on the canteen host computer in `c:\Users\Qbits\Documents\canteen\server\canteen.db`. On the phone, `SharedPreferences` stores only the configurable Server URL.

```mermaid
erDiagram
    USERS ||--o{ SESSIONS : holds
    USERS ||--o{ ORDERS : places

    USERS {
        INTEGER id PK
        TEXT email UK
        TEXT name
        TEXT role
        TEXT salt
        TEXT hash
    }

    SESSIONS {
        TEXT token PK
        INTEGER user_id FK
    }

    OTPS {
        TEXT email PK
        TEXT code
        TEXT role
        INTEGER expires_at
        INTEGER attempts
    }

    MENU {
        INTEGER id PK
        TEXT name
        TEXT category
        REAL price
        INTEGER available
    }

    ORDERS {
        INTEGER id PK
        INTEGER user_id FK
        TEXT day
        INTEGER token_no
        TEXT code
        TEXT items
        REAL total
        TEXT method
        INTEGER paid
        TEXT status
        TEXT qr_secret
        INTEGER redeemed
        TEXT created_at
        TEXT paid_at
        TEXT redeemed_at
    }
```

---

## 8. REST API Specification

Base URL: `http://<server-host>:3000` (all request/response payloads use `application/json`).

| Method | Endpoint | Allowed Role | Description |
| :--- | :--- | :--- | :--- |
| `POST` | `/auth/send-otp` | Public | Generate and email a 6-digit registration OTP via Gmail SMTP (`{ email, role }`). |
| `POST` | `/auth/register` | Public | Verify OTP and register a new `student` or `admin` account (`{ name, email, otp, password, role }`). |
| `POST` | `/auth/login` | Public | Authenticate with role enforcement (`{ email, password, role }`); returns Bearer `token`. |
| `GET` | `/menu` | `student`, `admin` | Retrieve full menu sorted by category and name. |
| `POST` | `/menu` | `admin` | Add a new menu item (`{ name, category, price }`). |
| `PUT` | `/menu/:id` | `admin` | Update menu item details or toggle `available`. |
| `DELETE` | `/menu/:id` | `admin` | Remove a menu item. |
| `POST` | `/orders` | `student` | Place a new order (`{ method: 'online' \| 'cash', items: [{ id, qty }] }`). |
| `GET` | `/orders/mine` | `student` | Fetch student's recent orders (includes `qr` only if `paid` and not `redeemed`). |
| `GET` | `/admin/orders` | `admin` | Fetch today's active/unredeemed orders for desk and kitchen processing. |
| `POST` | `/admin/pay/:id` | `admin` | Confirm cash payment for an unpaid cash order, unlocking its QR code. |
| `POST` | `/admin/status/:id` | `admin` | Update paid order status (`{ status: 'preparing' \| 'ready' }`). |
| `POST` | `/redeem` | `admin` | Atomically validate and redeem a one-time QR (`{ qr }`). Rejects invalid, unpaid, unready, or already-used QRs. |
| `GET` | `/admin/report` | `admin` | Retrieve today's sales summary (`orders`, `total`, `cash`, `online`). |

---

## 9. Deployment, Build & Operations Guide

### 9.1 Repository Structure
```text
canteen/
├── documentation.md               # Stakeholder & technical system specification
├── apk/
│   ├── E-Cafetaria-Student.apk    # Release APK for Students
│   └── E-Cafetaria-Admin.apk      # Release APK for Canteen Admins
├── server/
│   ├── server.js                  # Local Node.js backend
│   └── canteen.db                 # SQLite database (auto-initialized on first run)
└── app/                           # Flutter Android project (Android-only targets)
    ├── lib/
    │   ├── main.dart
    │   ├── app.dart
    │   └── api.dart
    └── android/app/build.gradle.kts
```

### 9.2 Configuring Gmail OTP & Running the Local Backend
1. In your Google Account, enable **2-Step Verification** and generate a 16-character **App Password** (under *Security → App passwords*).
2. Open `c:\Users\Qbits\Documents\canteen\server\.env` (copied from `.env.example`) and set your credentials:
   ```env
   GMAIL_USER=yourgmail@gmail.com
   GMAIL_APP_PASSWORD=xxxx xxxx xxxx xxxx
   PORT=3000
   ```
   *(If left as placeholder, OTP codes are printed to the server console for local testing.)*
3. Start the server:
```powershell
cd c:\Users\Qbits\Documents\canteen\server
node server.js
```
The server starts on `0.0.0.0:3000`. On first launch, it automatically creates `canteen.db` and seeds default menu items and demo accounts.

### 9.3 Connecting Android Devices
- **Option A — Same Wi-Fi Network (Recommended for Canteen Operation):**
  1. Ensure the canteen PC and phones are connected to the same Wi-Fi router.
  2. Run `ipconfig` on the PC to find its IPv4 address (e.g., `192.168.0.105`).
  3. Open the app, tap the **Settings (gear)** icon at the top-right of the Login screen, enter `http://192.168.0.105:3000`, and tap **Save**.
- **Option B — USB Cable (Testing / Demo via ADB):**
  ```powershell
  adb reverse tcp:3000 tcp:3000
  ```
  Keep the default Server URL (`http://127.0.0.1:3000`).

### 9.4 Building Release APKs from Source
```powershell
cd c:\Users\Qbits\Documents\canteen\app

# Build Student APK
flutter build apk --release --flavor student --dart-define=APP_ROLE=student

# Build Admin APK
flutter build apk --release --flavor admin --dart-define=APP_ROLE=admin
```

### 9.5 Pre-Seeded Demo Accounts
| App | Email | Password |
| :--- | :--- | :--- |
| **E-Cafetaria (Student)** | `student@ecafetaria.com` | `1234` |
| **E-Cafetaria Admin** | `admin@ecafetaria.com` | `admin123` |

*(Additional Student and Admin accounts can be registered directly via **Create account**.)*

---

## 10. Future Roadmap (Phase 2)

1. **Live Payment Gateway Integration:** Replace the mock instant online confirmation with bKash / Nagad / SSLCommerz merchant APIs.
2. **Cloud Hosting & HTTPS:** Migrate the backend from a local PC to a cloud VPS with TLS/SSL for campus-wide mobile-data access.
3. **Push Notifications:** Integrate Firebase Cloud Messaging (FCM) so students receive background alerts even when the app is minimized.
4. **Inventory & Analytics:** Add per-item stock counters, low-stock warnings, and weekly/monthly downloadable sales reports.
5. **Thermal Receipt Printer (Optional):** Add optional 58mm Bluetooth thermal printing for walk-in customers without smartphones.
