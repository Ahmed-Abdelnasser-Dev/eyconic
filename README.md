# Eyeconic

The companion mobile app for **Eyeconic smart glasses**. The phone acts as the glasses' brain: it runs a local wireless server, receives images and voice clips from the glasses, sends them to an AI model, and sends the answer back.

## How it works

```
 Smart glasses  --(Wi-Fi socket: image / audio)-->  Eyeconic app (local server)
                                                          |
                                                          v
                                                   Google Gemini
                                                          |
 Smart glasses  <--------------(AI response)--------------+
```

## Features

- **Wireless server mode:** turn the phone into a local server the glasses connect to over Wi-Fi, with token-checked connections
- **Image, audio, and combined messages** from the glasses, answered by **Gemini 2.0 Flash**
- **AI chatbot** in the app with chat history, streaming replies, and voice input (speech to text and audio recording)
- **Authentication:** register, login, logout, and token refresh
- **Account management:** view and edit your profile
- **Home dashboard** with glasses activity and device status
- **Help and support** and **WhatsApp linking**

## Architecture

Modular, feature-first structure using **MVVM** with the repository pattern and **Provider** for state:

```
lib/
├── core/
│   ├── di/              Dependency setup
│   ├── network/         API client, exceptions, network info
│   ├── repositories/
│   ├── services/        Wireless server service + Gemini helper
│   ├── usecases/
│   └── utils/           Permissions, result type
├── features/
│   ├── auth/            data / domain / presentation (views + viewmodels)
│   ├── authentication/  Login and register pages
│   ├── ai/              Chatbot, chat history, AI services
│   ├── account/
│   └── home/
└── shared/              Navbar, action bar, shared widgets, API helpers
```

## Tech Stack

| Concern | Packages |
|---|---|
| State | provider |
| AI | google_generative_ai (Gemini) |
| Networking | dio, http_parser, network_info_plus |
| Voice | stts, another_audio_recorder |
| Media | image_picker, path_provider |
| Storage | shared_preferences |
| Platform | permission_handler, url_launcher |
| Config | flutter_dotenv |

## Getting Started

```bash
git clone https://github.com/Ahmed-Abdelnasser-Dev/eyconic.git
cd eyconic
flutter pub get
```

Create a `.env` file in the project root with your Gemini API key and backend URL, then run:

```bash
flutter run
```

The wireless server needs the phone and the glasses on the same Wi-Fi network, plus network permissions on the device.
