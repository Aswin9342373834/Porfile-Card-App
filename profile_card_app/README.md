# Profile Card App

### Task 1 – Your First Mobile App

A clean, responsive Flutter portfolio profile card application built with Material 3, featuring developer profile details, wrapped skill chips, and interactive Email and LinkedIn contact actions.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13%2B-0175C2?style=flat-square&logo=dart&logoColor=white)
![Material 3](https://img.shields.io/badge/Material%203-Light%20Theme-1D63DC?style=flat-square)

---

## Project Overview

**Profile Card App** is a Flutter-based mobile application that presents a developer/student profile card with personal information, technical skills, and direct contact options. The codebase separates profile data, centralized Material 3 theming, and modular UI widgets for maintainability and responsiveness across screen orientations and system font sizes.

---

## Features

- **Profile Photograph**: Circular avatar display with a subtle border and soft shadow.
- **Name & Role**: Displays developer name (`M. Aswin Muthaiya`) and role (`B.Tech Information Technology Student`).
- **Personal Biography**: Concise multi-line bio highlighting Full Stack Development, Mobile Application Development, and Artificial Intelligence.
- **Skill Chips**: Rounded stadium-shaped chips (`Python`, `Java`, `JavaScript`, `Flutter`, `React`, `Node.js`, `SQL`, `MongoDB`) that wrap cleanly across lines.
- **Email Contact Button**: Launches the device email client via `mailto:` with a pre-filled subject line and `SnackBar` fallback feedback if no email app is available.
- **LinkedIn Profile Button**: Opens the LinkedIn profile URL in an external browser via `url_launcher` with graceful error handling.
- **Modern Material 3 Design**: Clean light-only theme with a white card surface, light background, and professional blue primary accent (`#1D63DC`).
- **Responsive Portrait & Landscape Layouts**: Adapts from a single-column card in portrait to a balanced two-column card on wider/landscape viewports (`>= 680px` width) inside a scrollable container.
- **Large Font Accessibility**: Tested with larger system text scaling without `RenderFlex` overflow.

---

## Screenshots

### Portrait

<img src="screenshots/portrait.png" width="280" alt="Profile Card App portrait layout" />

### Landscape

<img src="screenshots/landscape.png" width="520" alt="Profile Card App landscape layout" />

---

## Technology Stack

- **Framework**: Flutter
- **Language**: Dart
- **Design System**: Material 3 (`useMaterial3: true`, light theme)
- **External Links**: [`url_launcher`](https://pub.dev/packages/url_launcher) (`^6.3.1`)
- **Target & Verification**: Android Emulator (`Pixel_9_Pro`)

---

## Project Structure

```text
profile_card_app/
├── android/                        # Android platform configuration & AndroidManifest.xml
├── assets/
│   └── avatars/                    # Placeholder PNG avatars (avatar_1.png – avatar_6.png)
├── lib/
│   ├── data/
│   │   └── profile_data.dart       # Immutable ProfileData model and current profile values
│   ├── screens/
│   │   └── profile_screen.dart     # Responsive portrait/landscape ProfileScreen
│   ├── theme/
│   │   └── app_theme.dart          # Centralized Material 3 light theme and colors
│   ├── widgets/
│   │   ├── contact_buttons.dart    # Email & LinkedIn action buttons using url_launcher
│   │   ├── profile_header.dart     # Circular avatar, name, role, and bio header
│   │   └── skill_chip.dart         # Rounded stadium-shaped skill chip widget
│   └── main.dart                   # Application entry point (ProfileCardApp)
├── screenshots/
│   ├── portrait.png                # Portrait emulator screenshot
│   └── landscape.png               # Landscape emulator screenshot
├── test/
│   └── widget_test.dart            # Widget tests for UI, responsiveness, and link handling
├── .gitignore                      # Git ignore rules for Flutter, Dart, Android, and IDE files
├── analysis_options.yaml           # Lint rules (flutter_lints)
├── pubspec.yaml                    # Dependencies and asset registration
├── pubspec.lock                    # Locked package versions
└── README.md                       # Project documentation
```

---

## Prerequisites

1. **Flutter SDK**: Install Flutter (3.x or later, with Dart SDK included) from the [official Flutter installation guide](https://docs.flutter.dev/get-started/install) and verify with `flutter doctor`.
2. **Android Studio**: Install [Android Studio](https://developer.android.com/studio) along with the Android SDK and Android SDK Command-line Tools.
3. **Android Emulator**: Open Android Studio **Device Manager** (or use `flutter emulators`) to create and launch a virtual device (e.g., `Pixel_9_Pro`).

---

## Installation and Setup

```bash
git clone https://github.com/Aswin9342373834/Porfile-Card-App.git
cd profile_card_app
flutter pub get
```

---

## Run the Application

Ensure an Android emulator is running or a physical Android device is connected, then run:

```bash
flutter run
```

---

## Build APK

To build a release APK:

```bash
flutter build apk --release
```

The generated APK is located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

---

## Customization

### Update Name, Bio, Skills, Email, LinkedIn URL, and Avatar

Edit `ProfileData.current` in [`lib/data/profile_data.dart`](lib/data/profile_data.dart):

- **Avatar**: Place your image in `assets/avatars/` and update `avatarAssetPath` (default: `'assets/avatars/avatar_1.png'`).
- **Name**: Update `name`.
- **Role**: Update `role`.
- **Bio**: Update `bio`.
- **Skills**: Update the `skills` list.
- **Email**: Replace the placeholder `email` and `emailSubject` values.
- **LinkedIn URL**: Replace the placeholder `linkedInUrl` value.

### Update Theme Colors

Edit the color constants and `ThemeData` configuration in [`lib/theme/app_theme.dart`](lib/theme/app_theme.dart) (such as `AppTheme.primary`, `AppTheme.primarySoft`, `AppTheme.scaffoldBackground`, and `AppTheme.cardSurface`).

---

## Testing

The project has been verified with static analysis and automated widget tests:

- **Static Analysis (`flutter analyze`)**: Passed with `No issues found!`.
- **Widget Tests (`flutter test`)**: All 3 tests in [`test/widget_test.dart`](test/widget_test.dart) passed:
  - **Profile Content**: Verifies the avatar image, name, role, bio, all 8 skill chips, and both contact buttons render.
  - **Portrait, Landscape & Large Font Layout**: Verifies rendering with `TextScaler.linear(2.0)` at `390x844` (portrait) and `844x390` (landscape) with zero layout exceptions or overflows.
  - **Contact Link Handling**: Verifies `mailto:` and `https` LinkedIn URIs are constructed and dispatched with the expected launch modes, and that launch failures display a `SnackBar` message.

Run the checks locally with:

```bash
flutter analyze
flutter test
```

---

## Author

**M. Aswin Muthaiya**  
B.Tech Information Technology Student  
GitHub: [https://github.com/Aswin9342373834](https://github.com/Aswin9342373834)

---

## License

No license has been specified for this repository.
