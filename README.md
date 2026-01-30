# Driver Trip Tracker

A production-ready Flutter application for tracking driver trips with Clean Architecture.

## Features
- **Authentication**: Phone Authentication via Firebase.
- **Trip Tracking**: Real-time GPS and Odometer capture.
- **Offline Support**: Local storage caching with Hive.
- **Sync**: Auto-sync when internet is available.

## Architecture
This project follows **Clean Architecture** with **MVVM**.
- **Data Layer**: Repositories, Data Sources (Remote/Local), Models.
- **Domain Layer**: Entities, UseCases (optional), Repository Interfaces.
- **Presentation Layer**: Riverpod Controllers, Screens, Widgets.

## Prerequisites
- Flutter SDK (Latest Stable)
- Dart SDK
- Android Studio / VS Code
- Firebase Account

## Setup Instructions

1. **Clone the repository**
2. **Install dependencies**
   ```bash
   flutter pub get
   ```
3. **Firebase Setup**
   - Create a project in Firebase Console.
   - Add Android App (Package: `com.example.driver_trip_tracker`).
   - Download `google-services.json` and place it in `android/app/`.
   - Enable **Phone Authentication** in Firebase Console.
   - Need SHA keys for Phone Auth.

4. **Code Generation**
   Run build runner to generate Riverpod providers, JSON serialization, and Hive adapters.
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

## Running the App
- **Android**:
  ```bash
  flutter run
  ```

## Project Structure
```
lib/
├── app/                  # App setup (main wrapper)
├── core/                 # Shared logic (Config, Errors, Network, Services)
├── features/             # Feature modules
│   ├── auth/             # Authentication (Phone/OTP)
│   ├── home/             # Dashboard
│   ├── trip/             # Trip logic (Start/End/Sync)
│   └── history/          # Trip logs
└── main.dart             # Entry point
```

## Config
- **Permissions**: Defined in `AndroidManifest.xml`.
- **Theme**: `lib/core/config/theme.dart`.
- **Routing**: `lib/core/config/router.dart`.
