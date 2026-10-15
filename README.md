# Flutter Firebase Starter

A small reference application for building Firebase-backed Flutter products with Riverpod and Go Router. The repository demonstrates authentication, protected navigation, Firestore profiles, validation, explicit asynchronous states, and a feature-oriented structure.

> This project is in development. The feature list below distinguishes the current baseline from the production-readiness roadmap.

## Current baseline

- Email/password registration, login, and logout.
- Firebase authentication-state provider.
- Go Router redirects for authenticated and unauthenticated routes.
- Firestore profile creation and retrieval.
- Form validation and loading-aware actions.
- Firebase error mapping in the service layer.
- Reusable UI components and feature-oriented folders.

## Roadmap to v1

- Password reset and email-verification flows.
- Explicit recovery when authentication succeeds but profile creation fails.
- Repository interfaces with fake implementations for tests.
- Firebase Emulator Suite configuration and tested restrictive rules.
- Unit, widget, redirect, and integration tests.
- Light/dark accessible themes.
- Continuous integration for formatting, analysis, tests, and build.

## Architecture

```text
lib/
├── core/
│   ├── constants/          # Shared visual and application constants
│   └── routing/            # Routes, guards, and redirect policy
├── features/
│   ├── auth/
│   │   ├── providers/      # Authentication state
│   │   ├── screens/        # Login and registration
│   │   └── widgets/        # Reusable authentication fields
│   └── home/
│       ├── providers/      # Profile state
│       └── screens/        # Protected home experience
├── shared/
│   ├── services/           # Firebase-facing services
│   └── widgets/            # Shared controls
└── main.dart
```

The current screens and Riverpod providers call concrete `AuthService` and `FirestoreService` classes, which use Firebase SDK instances. The router watches the authentication-state provider and redirects between login, registration, and home. Repository interfaces, fake implementations, and isolated domain tests are planned, not implemented.

## Prerequisites

- Flutter matching the Dart constraint in `pubspec.yaml`.
- Your own Firebase development project for Android, iOS, or Web.
- Firebase CLI and FlutterFire CLI. Follow the [official Flutter setup guide](https://firebase.google.com/docs/flutter/setup) for installation and platform requirements.

## Setup

```bash
git clone https://github.com/osamawaseem1/flutter_firebase_starter.git
cd flutter_firebase_starter
flutter pub get
firebase login
dart pub global activate flutterfire_cli
flutterfire configure
```

Select your own Firebase project and required platforms during configuration. Do not reuse the original project's identifiers from `firebase.json`. FlutterFire generates `lib/firebase_options.dart`, which is required by `main.dart` and intentionally ignored by this repository, along with the native Firebase configuration files.

In your Firebase Console:

1. Enable Email/Password under Authentication → Sign-in method.
2. Create a Firestore database.
3. Configure and test restrictive rules before connecting the app to real data. The application reads and writes profiles at `users/{uid}`; access should be scoped to the authenticated user's document, with appropriate field validation.

Then start the application on your configured device or browser:

```bash
flutter run
```

Firebase client configuration contains project identifiers, not server credentials. This repository keeps generated configuration out of version control so each developer configures their own project. Never commit service-account credentials, private signing keys, or server secrets.

## Security and production readiness

This starter is not a production-ready security baseline. It does not include checked-in Firestore rules, rule tests, emulator configuration, or App Check integration.

- Do not use open Firestore "test mode" rules for a deployed application or real user data. Client-side checks and route guards do not protect the database. Follow the [Firestore rules guide](https://firebase.google.com/docs/firestore/security/get-started), then test both allowed and denied access.
- Configure a separate development environment. The current code connects to the Firebase project selected during setup; it does not automatically use local emulators.
- Add and configure [App Check](https://firebase.google.com/docs/app-check/flutter/default-providers) as an additional protection before production use. It complements authentication and security rules; it does not replace them.
- Review authentication recovery, profile consistency, error reporting, data handling, and release configuration for the product you build from this starter.

## Verification

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
```

Run these checks after generating your Firebase configuration. No passing results or test coverage are claimed here. The repository currently has no automated tests or CI workflow. Once tests are added, run them with `flutter test`; emulator-backed integration and security-rule tests should be separate release checks.

For a manual smoke check in your own development project:

1. Register with a new test account and confirm its `users/{uid}` profile is created.
2. Sign out, then sign back in and confirm the profile loads.
3. Try an invalid email, a short password, mismatched passwords, and incorrect login credentials.
4. Check that unauthenticated access to `/home` redirects to login and that authenticated access to the login screen redirects home.
5. Exercise a failed profile read and failed profile creation. Treat the limitations below as follow-up work, not passing acceptance criteria.

## Important edge cases

- The router currently treats an unresolved authentication state as signed out; there is no dedicated auth-loading route.
- Registration and profile creation are separate operations and can fail independently. There is no recovery workflow when an account exists but its profile was not created.
- Shared buttons disable themselves while a request is loading; this is not server-side idempotency protection.
- Expected authentication errors are mapped to readable messages, but structured error reporting is not included.
- Password reset and email verification are not implemented.
- Firestore rules, not client-side checks, are the security boundary.

## Scope

This starter intentionally avoids business-specific screens. Social login, multi-tenancy, role management, payments, push notifications, and advanced offline synchronisation should be added only when a real product requires them.

The roadmap above describes the next steps. Features, security guarantees, and test coverage should only be documented as complete after they are implemented and verified.
