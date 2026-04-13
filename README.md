# EduBell Pro Mobile - Complete Setup Guide

## Quick Start (Run These Commands)

### Step 1: Install Flutter SDK

**Option A: Download Manually (Recommended if scripts fail)**
1. Go to: https://flutter.dev/docs/get-started/install/windows
2. Download the ZIP file
3. Extract to: `C:\Users\SZ\flutter`
4. Add `C:\Users\SZ\flutter\bin` to your PATH

**Option B: Run Setup Script**
```powershell
# Right-click setup-flutter.bat and select "Run as Administrator"
cd "C:\Users\SZ\Desktop\New folder (4)\edubell_pro\mobile"
.\setup-flutter.bat
```

### Step 2: Verify Flutter Installation

After restarting PowerShell:
```powershell
flutter doctor
```

You should see "Flutter" with green checkmarks.

### Step 3: Get Dependencies & Build

```powershell
# Navigate to project
cd "C:\Users\SZ\Desktop\New folder (4)\edubell_pro\mobile"

# Get dependencies
flutter pub get

# Run on device/emulator
flutter run

# Or build APK for testing
flutter build apk --debug
```

## Project Structure

```
mobile/
├── lib/
│   ├── main.dart                      # App entry, login, timetable screens
│   ├── data/local_db.dart             # SQLite offline database
│   ├── services/
│   │   ├── api_service.dart           # REST API client
│   │   └── notifier_service.dart     # Push notifications
│   └── ui/
│       ├── leave_request_screen.dart  # Leave request form & history
│       ├── substitution_center_screen.dart
│       └── admin/
│           ├── admin_dashboard_screen.dart
│           └── admin_leave_approval_screen.dart
├── android/                           # Android platform files
├── ios/                              # iOS platform files
├── pubspec.yaml                      # Dependencies
└── README.md                        # This file
```

## Features

- **Login**: Connect to school portal server
- **Timetable**: View daily classes (cached offline)
- **Leave Requests**: Submit & track leave
- **Substitutions**: Manage class coverage
- **Admin Dashboard**: Emergency alerts, mode control, leave approval
- **Push Notifications**: 3-minute class alerts
- **Offline Support**: SQLite local storage

## Troubleshooting

### "Flutter not recognized"
Add to PATH: `C:\Users\SZ\flutter\bin` (or wherever you extracted Flutter)

### "Android SDK not found"
Ensure Android SDK is installed. Update `android/local.properties`:
```
sdk.dir=C:\\Users\\SZ\\AppData\\Local\\Android\\Sdk
```

### Build errors
```powershell
flutter clean
flutter pub get
flutter build apk --debug
```

## API Backend Required

This app requires an EduBell Pro backend server. The default server IP is `192.168.1.100:5000` - change this on the login screen to match your server.

## Building Release APK

```powershell
flutter build apk --release
# Output: build\app\outputs\flutter-apk\app-release.apk
```

## Installing on Android Device

1. Enable USB debugging on your Android device
2. Connect device via USB
3. Run: `flutter install`

Or transfer the APK file manually to your device.
