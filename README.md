# Flutter Firebase Starter

A clean Flutter boilerplate for building Firebase-backed apps. Feature-based architecture, Riverpod state management, Go Router navigation with auth guards, and Firebase Auth + Firestore out of the box.

---

## What's included

- **Firebase Auth** — email & password sign in / register / sign out
- **Firestore** — user profile created on register, read on home screen
- **Riverpod** — static provider class pattern, no setState for business logic
- **Go Router** — named routes, automatic redirect based on auth state
- **Error handling** — Firebase error codes mapped to readable messages in the service layer
- **Loading states** — buttons show a spinner while async operations run
- **Form validation** — email format, password length, confirm password match

---

## Folder structure

```
lib/
├── core/
│   ├── constants/        # AppColors, AppTextStyles
│   └── routing/          # GoRouter config + named route constants
├── features/
│   ├── auth/
│   │   ├── providers/    # StreamProvider on Firebase auth state
│   │   ├── screens/      # LoginScreen, RegisterScreen
│   │   └── widgets/      # AuthField (reusable text field)
│   └── home/
│       ├── providers/    # FutureProvider reading Firestore user doc
│       └── screens/      # HomeScreen
├── shared/
│   ├── services/         # AuthService, FirestoreService
│   └── widgets/          # PrimaryButton (with loading state)
└── main.dart
```

---

## Setup

### 1. Clone the repo

```bash
git clone https://github.com/osamawaseem1/flutter_firebase_starter.git
cd flutter_firebase_starter
flutter pub get
```

### 2. Create a Firebase project

Go to [console.firebase.google.com](https://console.firebase.google.com) and create a new project.

### 3. Enable Email/Password auth

In the Firebase console → **Authentication** → **Sign-in method** → enable **Email/Password**.

### 4. Create a Firestore database

In the Firebase console → **Firestore Database** → **Create database** → start in test mode.

### 5. Connect Firebase to the app

Install the FlutterFire CLI if you haven't:

```bash
dart pub global activate flutterfire_cli
```

Then run:

```bash
flutterfire configure
```

Select your Firebase project when prompted. This generates `lib/firebase_options.dart`.

### 6. Run the app

```bash
flutter run
```

---

## Tech stack

| Tool | Purpose |
|------|---------|
| Flutter | UI framework |
| Firebase Auth | Authentication |
| Cloud Firestore | Database |
| flutter_riverpod | State management |
| go_router | Navigation |
