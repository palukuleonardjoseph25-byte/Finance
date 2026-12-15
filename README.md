# SAINT THOMAS SCHOOL FINANCE MANAGER

Cross-platform school finance management application for Complexe Scolaire Saint Thomas (CSST), Buhimba–Nyabyunyu, Goma, DRC.

## Initial foundation
- Flutter Android and Windows application
- Local-first design; financial data stays on the device in this starter
- USD and CDF currency support is planned at transaction level
- Role model: Promoter (sole super administrator), Direction, Comptable, Caissier
- Official CSST logo is intentionally a placeholder until the original image is supplied

## Build
Install Flutter and enable the Android or Windows desktop target, then run:

```bash
flutter pub get
flutter run
```

Android APK:
```bash
flutter build apk --release
```

Windows (run on Windows):
```bash
flutter config --enable-windows-desktop
flutter build windows --release
```

The GitHub Actions workflows build Android on GitHub-hosted Linux and Windows on GitHub-hosted Windows runners.

## Important security note
This is a starter foundation, not production-ready accounting software. Before real school use, implement authentication, encrypted backups, audit logs, tested permissions, data migration, and secure cloud synchronization. There is no universal password or developer backdoor.
