# Notes App (Flutter + Firebase)

A simple **Notes** application for Android built with **Flutter**, **Firebase Authentication**, and **Cloud Firestore**. It meets a typical technical-assignment scope: auth, user-scoped CRUD, state management, and a shippable APK.

---

## Features

| Area | Implementation |
|------|----------------|
| **Sign up** | Email & password → Firebase Auth + user profile doc in Firestore (`USERS`) |
| **Log in / log out** | Firebase Auth |
| **Session persistence** | Firebase Auth persists the session on device; after restart, the user stays signed in |
| **Notes CRUD** | Create, read (list), update, delete via Firestore |
| **Data isolation** | Notes are queried with `USER_ID == currentUser.uid` so each user only sees their own notes |
| **Additional (Option B)** | **Search notes by title** (client-side filter on the loaded list) |

---

## Tech stack

- **Flutter** (Android APK target)
- **Firebase**: Auth, Cloud Firestore  
- **State management**: [`provider`](https://pub.dev/packages/provider)
- **Routing**: [`go_router`](https://pub.dev/packages/go_router)

No other backend services are used.

---

## Project setup

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel recommended)
- [Firebase CLI](https://firebase.google.com/docs/cli) (optional, for configuring projects)
- Android Studio / SDK for building an APK
- A Firebase project with **Authentication (Email/Password)** and **Cloud Firestore** enabled

### 1. Clone and install dependencies

```bash
git clone <your-repo-url>
cd notes_app-main
flutter pub get
```

### 2. Firebase configuration (required)

This app uses FlutterFire options in `lib/firebase_options.dart`.

- If you open the project in a new environment, regenerate config for **your** Firebase project:

  ```bash
  dart pub global activate flutterfire_cli
  flutterfire configure
  ```

- Ensure **Email/Password** sign-in is enabled in Firebase Console → Authentication → Sign-in method.

### 3. Firestore indexes

Notes are loaded with:

- `collection('NOTES')`
- `where('USER_ID', isEqualTo: uid)`
- `orderBy('CREATED_AT', descending: true)`

Firestore may prompt you to create a **composite index** the first time you run the query. Use the link from the error log in the console, or add the suggested index manually.

### 4. Security rules (mandatory for production / review)

Lock data so users can only read/write their own documents. Example (adjust collection names if you change them):

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /NOTES/{noteId} {
      allow read, delete: if request.auth != null
        && resource.data.USER_ID == request.auth.uid;
      allow create: if request.auth != null
        && request.resource.data.USER_ID == request.auth.uid;
      allow update: if request.auth != null
        && resource.data.USER_ID == request.auth.uid;
    }
    match /USERS/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

Deploy rules from the Firebase Console or CLI. **Without rules, your database is not secure.**

---

## How to run locally

```bash
flutter pub get
flutter run
```

Select an Android emulator or a connected device.

---

## Build an APK (submission)

**Debug APK** (quick install for testing):

```bash
flutter build apk --debug
```

Output: `build/app/outputs/flutter-apk/app-debug.apk`

**Release APK** (signed; configure signing in `android/app/build.gradle` / `key.properties` as usual):

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

---

## Database schema (Cloud Firestore)

### Collection: `NOTES`

| Field (Firestore) | Type | Description |
|-------------------|------|-------------|
| `title` | string | Note title |
| `content` | string | Note body |
| `user_id` | string | Firebase Auth `uid` of the owner |
| `created_at` | timestamp | Set on create |
| `updated_at` | timestamp | Set on update (optional on older docs until edited) |

**Document ID** is the Firestore-generated id (used as `id` in the app).

### Collection: `USERS`

Profile fields for registration (see `UserModel` / `AuthService`). Document ID = user’s `uid`.

### Mapping to assignment field names

| Assignment | App / Firestore |
|------------|-----------------|
| `id` | Firestore document id |
| `title` | `title` |
| `content` | `content` |
| `created_at` | `created_at` |
| `updated_at` | `updated_at` |
| `user_id` | `user_id` |

---

## Authentication approach

- **Sign up**: `createUserWithEmailAndPassword` then `USERS/{uid}.set(...)`.
- **Sign in**: `signInWithEmailAndPassword`.
- **Sign out**: `signOut`.
- **Session**: Firebase Auth caches credentials on the device; `authStateChanges` drives navigation (see `Application` in `lib/main.dart` and `GoRouter` redirect in `lib/route_config/route_config.dart`).
- **Password reset**: Forgot-password flow sends Firebase reset email (`ForgotPasswordProvider`).

---

## App structure (high level)

- `lib/main.dart` — Firebase init, `MultiProvider`, auth-driven routing shell
- `lib/services/auth_service.dart` — Auth + user document helpers
- `lib/services/firestore_service.dart` — Notes CRUD + stream scoped by `USER_ID`
- `lib/provider/` — `NoteProvider`, auth/profile providers
- `lib/screen/` — Login, register, home (notes), profile
- `lib/route_config/route_config.dart` — `go_router` + auth redirect

---

## Assumptions & trade-offs

1. **Option A vs B**: **Option B (search by title)** is implemented; Option A (explicit offline UI) is not the focus. Firestore stream errors clear loading without crashing; a full offline banner/cache policy would be extra scope.
2. **Field naming**: Firestore uses uppercase keys (`TITLE`, `MESSAGE`, …) for historical consistency; the README maps them to the assignment’s naming.
3. **Google Sign-In**: Code may include dependencies or stubs; primary submission path is **email/password** as required.
4. **iOS / Web**: The assignment emphasizes **Android APK**; the project may compile for other targets but they are not the submission focus.
5. **Reviewer checklist**: Public GitHub repo + installable APK + this README are required for submission—verify before sending.

---

## License

Private / assignment use unless you add a license.
