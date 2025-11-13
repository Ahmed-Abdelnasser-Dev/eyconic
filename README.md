# eyconic

**eyconic** is a mobile application built with Flutter and primarily written in Dart. The project offers modern authentication, account management, and AI-powered features within an engaging UI designed for mobile use. The codebase follows a modular architecture, enabling easy updates and maintenance.

## Features

- **Account Management:** View and edit user profile information.
- **Authentication:** Register, login, and logout capabilities with secure password handling.
- **AI Chatbot:** Chatbot integration for intelligent responses (see `lib/features/ai/chatbot`).
- **Wireless Server Service:** Toggle mobile server for device communication (see `lib/core/services/wireless_server_service.dart`).
- **Bottom Navigation:** Smooth navigation between Home, Account, and AI sections.
- **Device Info:** Display and interact with device status.
- **Glasses Activity Tracking:** Track user activity related to smart glasses (visual elements in home view).
- **Help & Support:** Quick access to help resources from the Home view.
- **WhatsApp Linking:** Option to link and interact with WhatsApp.

## Packages Used

- **provider:** For state management across the app.
- **flutter_dotenv:** For environment variable management.
- **dio:** For HTTP networking and API calls.
- **shared_preferences:** For local persistent storage.
- **url_launcher:** For launching URLs from within the app.
- **image_picker:** For image selection from device gallery and camera.
- **another_audio_recorder:** For audio recording features.
- **path_provider:** For device path management.
- **permission_handler:** For managing device permissions.
- **flutter_svg:** For SVG asset rendering.

*(Other packages may be present; this is a summary from the code analysis.)*

## Architecture

- **Modular Architecture:** Code is separated by feature, with clear domains for authentication, account management, AI, and shared utilities.
- **MVVM (Model–View–ViewModel) Pattern:** Used for view-model separation and efficient state management, as seen in various `viewmodel.dart` files.
- **Repository Pattern:** Authentication logic uses repository abstraction covered in domain/repositories.

## State Management

- The app uses the **provider** package for state management.
- ViewModels are implemented throughout features (see `viewmodel.dart` files) to handle UI state and business logic.

## Getting Started

### Prerequisites

- [Flutter](https://flutter.dev/docs/get-started/install) (latest stable)
- Dart SDK (bundled with Flutter)
- Android/iOS emulator or physical device

### Installation

1. **Clone the repository:**
   ```shell
   git clone https://github.com/Ahmed-Abdelnasser-Dev/eyconic.git
   cd eyconic
   ```
2. **Install dependencies:**
   ```shell
   flutter pub get
   ```
3. **Setup .env (if required):**
   - Create a `.env` file in the root directory and provide necessary environment variables.

4. **Run the app:**
   ```shell
   flutter run
   ```
