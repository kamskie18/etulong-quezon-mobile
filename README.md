# eTulong-Quezon

A Flutter/Dart prototype for constituents in Quezon, Bukidnon to review assistance guidance and track applications, with Staff and Admin demo workflows. Document checking is manual; the scanner is a non-working preview. SMS, online document submission, automatic OCR, online payouts, and municipal system integration are outside this prototype's scope.

## Requirements

- Flutter SDK on the stable channel, with Android toolchain for phone builds
- Visual Studio Code with the Flutter and Dart extensions
- Firebase project configuration is already generated for Android and Web

From the project folder, check the setup:

```powershell
flutter doctor -v
flutter pub get
flutter devices
```

## Run in VS Code

1. Open the extracted or cloned project folder using **File → Open Folder**.
2. Open **Terminal → New Terminal** and run `flutter pub get` once after opening or pulling changes.
3. Pick a target from the device selector in the lower right. Press **F5** to run, or use **Run → Start Debugging**.
4. To launch a local web build from the terminal, run:

```powershell
flutter run -d chrome
```

This starts Flutter's local development server and opens the app in Chrome. Stop it with **Ctrl+C**.

## Run on an Android phone

### USB

1. On the phone, enable **Developer options** and **USB debugging**.
2. Connect the phone by USB and accept the debugging prompt on the phone.
3. In VS Code's terminal, run `flutter devices`; confirm the phone appears.
4. Run `flutter run -d <device-id>` using the listed device ID, or select the phone in VS Code and press **F5**.

### Same Wi-Fi (web preview)

If you want to open the web preview on a phone without installing the Android build, connect the computer and phone to the same Wi-Fi. Run:

```powershell
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

On the phone, open `http://<computer-local-ip>:8080`. Allow Flutter/Dart through Windows Firewall on the private network if prompted. This is a development preview, not a public deployment. Stop it with **Ctrl+C**.

## Demo sign-in

Constituents can create accounts with an email and password. The login screen also keeps local demo accounts for the presentation:

| Role | Mobile | Password |
| --- | --- | --- |
| Resident | `09171234567` | `password123` |
| Staff | `09198882026` | `password123` |
| Admin | `09229995555` | `password123` |

Use the quick-fill buttons on the login screen for the presentation demo.

## Firebase status

Firebase Core is initialized for Android and Web. Constituent sign-up/sign-in uses Firebase Email/Password Authentication, and a restricted Firestore `users/{uid}` profile stores the resident's name, email, mobile number, barangay, and fixed `constituent` role. Residents can only create/read their own profile; they cannot choose staff/admin roles. Application records, notifications, and evaluation submissions still use local JSON storage, so those records do not sync between devices yet. Staff/admin access remains on local demo accounts.

## Main code areas

- `lib/features/onboarding/` — welcome and language selection
- `lib/features/constituent/` — resident dashboard, application, tracking, guidance
- `lib/features/staff/` — intake queue, manual document verification, scanner preview
- `lib/features/admin/` — municipality overview, audit history, announcements
- `lib/core/services/` — repository interface, local JSON storage, demo seed data
- `lib/core/providers/` — app, language, and theme state
