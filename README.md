# Learn with Jiji – The AI Learning Companion

A single-screen Flutter application acting as an AI learning assistant. Users can ask questions (e.g., "Explain RAG") and receive structured explanations with mocked resources.

## 📱 Features
- **Clean UI**: Modern, Material 3 design with a friendly avatar and clear layout.
- **State Management**: Uses `Provider` for clean state separation (Idle, Loading, Success, Error).
- **AI Integration**:
  - Supports **Groq API** calls if an API key is provided.
  - Automatic **Fallback Mock** data if no key is present (safe for demos).
- **Resource Cards**: Mocked interactions for "Open" and "Watch" actions.

## 🤖 AI Tools Used
I used Google Deepmind's agentic coding assistant to accelerate the development process.
- **Project Structure**: Auto-generated the folder hierarchy (`features`, `services`, `models`).
- **Boilerplate**: Quickly scaffolded `pubspec.yaml`, `main.dart`, and the `ChangeNotifier` setup.
- **UI Code**: Generated the complex nested widget tree for `LandingScreen` based on the design description, saving significant manual coding time.
- **Logic**: Implemented the fallback logic and JSON parsing in `GroqService` to robustly handle API availability.

## 🚀 How to Run

### Prerequisites
- Flutter SDK installed.
- An Android Emulator or Physical Device.

### Setup
1. **Get Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run (Mock Mode - No Key Needed)**:
   ```bash
   flutter run
   ```
   *This will use the built-in mock response for "Explain RAG".*

3. **Run (With Groq API Key)**:
   ```bash
   flutter run --dart-define=GROQ_API_KEY=your_actual_api_key_here
   ```

### Build APK
To generate a release APK:
```bash
flutter build apk --release
```
The APK will be located at `build/app/outputs/flutter-apk/app-release.apk`.

## 🔒 Security Note
This app uses `--dart-define` to inject API keys at compile time.
- **Development**: This prevents hardcoding secrets in the source code.
- **Production**: In a real-world scenario, you should **NEVER** ship API keys in the client code (APK), even if obfuscated. Instead, using a backend proxy (e.g., Firebase Cloud Functions, AWS Lambda) is the standard practice to keep secrets server-side.
