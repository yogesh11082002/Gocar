# Gocar Motor – Phase-1

A multi-app Flutter project for premium car care services.

## Project Structure

```
Gocar Motor/
├── gocar_customer/     # Customer App (Subscriptions, QR Tracking, Franchise Booking)
├── gocar_partner/      # Partner App (Cleaner, Supervisor, Franchise, Admin dashboards)
└── README.md
```

## Apps

### 🚗 Gocar Customer App
For vehicle owners to:
- Subscribe to daily car cleaning services
- Monitor cleaning via QR codes
- Book franchise services (Steam wash, Detailing, etc.)
- Track payments and invoices

### 🔧 Gocar Partner App
For operations team with role-based access:
- **Cleaner**: Daily schedule, QR scan start/end, earnings
- **Supervisor**: Customer onboarding, cleaner management, complaints
- **Franchise**: Service management, booking requests, revenue tracking
- **Admin**: System-wide KPIs, user approvals, QR inventory, reporting

## Tech Stack
- **Frontend**: Flutter (Dart)
- **Backend** (Phase-2): Firebase + MongoDB
- **Design**: Dark theme, Material 3, Google Fonts (Outfit)

## Getting Started

```bash
# Customer App
cd gocar_customer
flutter pub get
flutter run

# Partner App
cd gocar_partner
flutter pub get
flutter run
```

## Phase-1 Status
- [x] Project structure & design system
- [x] Customer App: Login, OTP, Dashboard, Cleaning, Bookings, Profile
- [x] Partner App: Login with role selection
- [x] Cleaner Dashboard
- [x] Supervisor Dashboard
- [x] Franchise Dashboard
- [x] Admin Dashboard
- [ ] Detailed sub-screens (in progress)
