# Profile Card App

A clean, responsive Material 3 Flutter mobile application displaying a developer portfolio profile card for **M. Aswin Muthaiya**.

## Overview

Built as Task 1 of the VirtualWorks App Development internship, this application presents a modern light-theme profile card with a circular avatar, developer bio, wrapped skill chips, and working Email and LinkedIn action buttons powered by `url_launcher`.

## Features

- **Clean Material 3 Light UI**: White card surface on a subtle light background with a professional blue primary accent (`#1D63DC`), soft borders, and elevation shadows.
- **Modular Architecture**: Separated data, theme, screen, and reusable UI widgets (`ProfileHeader`, `SkillChip`, `ContactButtons`).
- **Wrapped Skill Chips**: Displays `Python`, `Java`, `JavaScript`, `Flutter`, `React`, `Node.js`, `SQL`, and `MongoDB` in stadium-shaped chips that wrap cleanly across lines.
- **External Link Handling**:
  - **Email Me**: Opens the device email client via `mailto:` with a pre-filled subject.
  - **LinkedIn**: Opens the LinkedIn profile in an external browser.
  - Graceful error feedback via `SnackBar` when no handler is available.
- **Responsive & Accessible**: Adapts between portrait (single-column) and landscape/wide (two-column) layouts, supports scrolling, and handles large Android system font sizes without `RenderFlex` overflow.

## Technology Stack

- **Framework**: Flutter (Material 3)
- **Language**: Dart
- **Packages**: `url_launcher`
- **Target Platform**: Android (tested on Android Emulator / debug APK)

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.x+)
- Dart SDK (bundled with Flutter)
- Android Studio / Android SDK & an Android Emulator or physical Android device

## Installation

1. Navigate to the project directory:
   ```bash
   cd profile_card_app
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```

## Running the Application

1. Start an Android emulator (or connect a physical device with USB debugging enabled):
   ```bash
   flutter emulators --launch Pixel_9_Pro
   ```
2. Run the app:
   ```bash
   flutter run
   ```
3. To build a debug APK:
   ```bash
   flutter build apk --debug
   ```

## Customizing Profile Information

### Replacing the Profile Photo

1. Add your image file (e.g., `my_photo.png`) inside `assets/avatars/`.
2. Update `avatarAssetPath` in `lib/data/profile_data.dart`:
   ```dart
   avatarAssetPath: 'assets/avatars/my_photo.png',
   ```

### Updating Email and LinkedIn Links

Open `lib/data/profile_data.dart` and replace the placeholder values in `ProfileData.current`:

```dart
email: 'your.email@example.com',
emailSubject: 'Hello M. Aswin Muthaiya',
linkedInUrl: 'https://www.linkedin.com/in/your-profile',
```

## Project Structure

```text
profile_card_app/
├── assets/
│   └── avatars/
├── lib/
│   ├── data/
│   │   └── profile_data.dart
│   ├── screens/
│   │   └── profile_screen.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── widgets/
│   │   ├── contact_buttons.dart
│   │   ├── profile_header.dart
│   │   └── skill_chip.dart
│   └── main.dart
├── test/
│   └── widget_test.dart
└── pubspec.yaml
```

## Screenshots

| Portrait | Landscape |
| --- | --- |
| ![Portrait Screenshot](screenshots/portrait.png) | ![Landscape Screenshot](screenshots/landscape.png) |
