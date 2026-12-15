# SAINT THOMAS SCHOOL FINANCE MANAGER

Cross-platform school finance management application for Complexe Scolaire Saint Thomas (CSST), Buhimba–Nyabyunyu, Goma, DRC.

## Initial foundation

- Flutter Android and Windows application.
- Local-first design with SQLite database.
- USD and CDF currency support.
- Roles: Promoter (sole super administrator), Direction, Accountant and Cashier.
- Official CSST logo will be added later.

## Official school logo

The original CSST logo must be used as:
- Android and Windows application icon.
- Login and splash screen logo.
- Dashboard logo.
- Subtle background watermark.
- Receipts and financial reports.

Do not replace or redesign the official logo.

## Build

Install Flutter and enable the Android or Windows development platform.

Run:
flutter pub get
flutter run

Android APK:
flutter build apk --release

## Security

This is an initial foundation. Authentication, permissions, secure backups, audit logs and cloud synchronization must be completed and tested before using real financial data.
