# CVMA Library Chatbot (Flutter)

## Run
1. Install Flutter: https://docs.flutter.dev/get-started/install
2. In an empty folder run `flutter create cvma_library_bot`, then copy `pubspec.yaml` and the `lib/` folder from here over the generated ones
   (or run `flutter create .` inside this folder to generate the Android/iOS folders).
3. `flutter pub get` then `flutter run`
4. Build an APK: `flutter build apk`

## Customize
- `lib/library_data.dart`: real hours, rules, contact, and the book catalog.
- `lib/bot.dart`: intents and keywords the bot understands (add Amharic / Afaan Oromoo keywords here).

## Next steps
- Load the catalog from a backend (REST API) instead of the sample list.
- For an AI-powered bot, call your own server that talks to an LLM API. Never store an API key in the app.

## Build the APK without installing anything (GitHub)
1. Create a free GitHub account and a new repository.
2. Upload everything in this folder (including the hidden `.github` folder) to the repository's `main` branch.
3. Open the repository's **Actions** tab, wait about 5 minutes for "Build Android APK" to finish.
4. Open the finished run, download **cvma-library-apk**, unzip it, and send `app-release.apk` to your phone.
5. On the phone, open the file and allow "Install unknown apps" when asked.
