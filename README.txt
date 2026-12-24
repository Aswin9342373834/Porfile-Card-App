# Profile Card App

### Task 1 – Your First Mobile Application

A modern, responsive mobile application built using **Flutter and Dart** to showcase personal profile information, technical skills, and professional contact details through a clean and intuitive interface.

\<p align="center">
&#x20; \<img src="screenshots/portrait.png" alt="Profile Card App - Portrait View" width="280"/>
\</p>

\<p align="center">
&#x20; \<img src="[https://img.shields.io/badge/Flutter-Framework-02569B?logo=flutter&logoColor=white](https://img.shields.io/badge/Flutter-Framework-02569B?logo=flutter\&logoColor=white)" />
&#x20; \<img src="[https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart&logoColor=white](https://img.shields.io/badge/Dart-Programming%20Language-0175C2?logo=dart\&logoColor=white)" />
&#x20; \<img src="[https://img.shields.io/badge/Material%203-UI%20Design-6750A4](https://img.shields.io/badge/Material%203-UI%20Design-6750A4)" />
&#x20; \<img src="[https://img.shields.io/badge/Platform-Android-green](https://img.shields.io/badge/Platform-Android-green)" />
\</p>

---

## 1. Project Overview

The **Profile Card App** is a Flutter-based mobile application designed to present an individual's professional identity in a simple and visually appealing format.

The application displays a profile photograph, personal introduction, technical skills, and contact options. It follows modern Material 3 design principles and provides a responsive interface for different screen orientations and accessibility settings.

This project demonstrates fundamental Flutter development concepts, reusable UI components, responsive layouts, theme management, and external application integration.

## 2. Key Features

- **Profile Information:** Displays profile photograph, name, professional role, and biography.
- **Technical Skills:** Presents technical skills using visually organized rounded chips.
- **Email Integration:** Opens the device's email application through a mailto link.
- **LinkedIn Integration:** Opens the LinkedIn profile through an external URL.
- **Modern UI:** Uses Material 3 components with a professional light theme.
- **Responsive Layout:** Supports portrait and landscape screen orientations.
- **Accessibility:** Supports larger system font sizes without layout overflow.
- **Reusable Components:** Maintains a modular and organized Flutter architecture.

## 3. Application Screenshots

### Portrait Mode

\<p align="center">
&#x20; \<img src="screenshots/portrait.png" alt="Profile Card App Portrait Screenshot" width="280"/>
\</p>

### Landscape Mode

\<p align="center">
&#x20; \<img src="screenshots/landscape.png" alt="Profile Card App Landscape Screenshot" width="650"/>
\</p>

## 4. Technology Stack

| Technology         | Purpose                                 |
| ------------------ | --------------------------------------- |
| Flutter            | Mobile application framework            |
| Dart               | Application programming language        |
| Material 3         | User interface design system            |
| url_launcher       | Email and external link integration     |
| Android Studio     | Emulator and Android development        |
| Visual Studio Code | Development environment                 |
| Git & GitHub       | Version control and source code hosting |

## 5. Project Structure

```text
profile_card_app/
│
├── android/
│
├── assets/
│   └── avatars/
│       ├── avatar_1.png
│       ├── avatar_2.png
│       ├── avatar_3.png
│       ├── avatar_4.png
│       ├── avatar_5.png
│       └── avatar_6.png
│
├── lib/
│   ├── main.dart
│   │
│   ├── data/
│   │   └── profile_data.dart
│   │
│   ├── screens/
│   │   └── profile_screen.dart
│   │
│   ├── theme/
│   │   └── app_theme.dart
│   │
│   └── widgets/
│       ├── profile_header.dart
│       ├── skill_chip.dart
│       └── contact_buttons.dart
│
├── screenshots/
│   ├── portrait.png
│   └── landscape.png
│
├── test/
│   └── widget_test.dart
│
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
├── .gitignore
└── README.md
```

## 6. Application Configuration

### Prerequisites

Before running the application, ensure the following tools are installed:

- Flutter SDK
- Dart SDK (included with Flutter)
- Android Studio
- Visual Studio Code
- Android Emulator or physical Android device

Verify your Flutter installation:

```bash
flutter doctor
```

### Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

Navigate to the project directory:

```bash
cd profile_card_app
```

### Install Dependencies

```bash
flutter pub get
```

### Run the Application

Start your Android emulator and execute:

```bash
flutter run
```

## 7. Build Android APK

To generate a release APK:

```bash
flutter build apk --release
```

The generated APK will be available at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

The APK can be installed on a compatible Android device for testing.

## 8. Customization

The application uses a modular structure, making profile information easy to update.

| Customization                 | File                              |
| ----------------------------- | --------------------------------- |
| Name, role and biography      | `lib/data/profile_data.dart`      |
| Technical skills              | `lib/data/profile_data.dart`      |
| Email address                 | `lib/data/profile_data.dart`      |
| LinkedIn URL                  | `lib/data/profile_data.dart`      |
| Profile photograph            | `assets/avatars/`                 |
| Application colours and theme | `lib/theme/app_theme.dart`        |
| Profile layout                | `lib/screens/profile_screen.dart` |

Update the profile information in the data file and replace the avatar asset when required.

## 9. Testing and Verification

The application was tested using Flutter tools and an Android emulator.

| Verification                     | Result     |
| -------------------------------- | ---------- |
| Dependency installation          | Passed     |
| Dart formatting                  | Passed     |
| Flutter static analysis          | Passed     |
| Widget tests                     | 3/3 Passed |
| Portrait layout                  | Passed     |
| Landscape layout                 | Passed     |
| Large font scaling               | Passed     |
| Contact link handling            | Tested     |
| Android debug APK build          | Successful |
| Emulator installation and launch | Successful |

**Testing commands:**

```bash
dart format lib test
flutter analyze
flutter test
flutter build apk --debug
```

## 10. Future Enhancements

Potential improvements for future versions include:

- Editable profile information.
- Additional social media integrations.
- Profile sharing functionality.
- Multiple theme customization options.
- Enhanced profile animations.

## 11. Author

**M. Aswin Muthaiya**

B.Tech – Information Technology

Interested in Flutter Development, Full Stack Development, Artificial Intelligence, and Mobile Application Development.

---

## 12. License

No open-source license has currently been specified for this project.

---

\<p align="center">   \*\*Built with Flutter and Dart\*\* \</p>

\<p align="center">   A simple step towards building modern mobile applications. \</p>
