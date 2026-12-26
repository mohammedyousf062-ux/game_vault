# GameVault (Final Project)

## Setup
1. Create a project at console.firebase.google.com.
2. Authentication > Sign-in method: enable **Email/Password** and **Google**.
3. In this folder run:
       npm install -g firebase-tools
       firebase login
       dart pub global activate flutterfire_cli
       flutterfire configure
   This replaces `lib/firebase_options.dart`.
4. For Google sign-in (Android): run `cd android` then `./gradlew signingReport`
   (Windows: `.\gradlew signingReport`). Add the SHA-1 in Firebase >
   Project settings > your Android app, then run `flutterfire configure` again.
5. `flutter pub get` then `flutter run`

## How it works (for the talk)
- **Data:** page -> GamesProvider -> GameService (GET) -> JSON -> Game.fromJson.
- **notifyListeners():** tells every widget that watches the provider to rebuild.
- **context.watch vs context.read:** watch rebuilds on changes; read is used
  inside buttons and initState to only call a method.
- **Login:** LoginPage -> UserProvider.login -> Firebase. A failure gives an
  error code, which becomes a translated message.
- **StatefulWidget without setState:** used only for initState (start a request)
  and dispose (text controllers).
