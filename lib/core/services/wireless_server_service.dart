import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:eyconic/shared/api/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class PermissionsService {
  static Future<bool> requestNetworkPermissions() async {
    if (Platform.isAndroid) {
      if (await Permission.nearbyWifiDevices.request().isGranted) {
        return true;
      }
      if (await Permission.locationWhenInUse.request().isGranted) {
        return true;
      }
      return false;
    }
    return true;
  }

  static Future<bool> hasRequiredPermissions() async {
    if (Platform.isAndroid) {
      return await Permission.nearbyWifiDevices.isGranted ||
          await Permission.locationWhenInUse.isGranted;
    }
    return true;
  }
}

class ReceivedMessage {
  final String type;
  final String? text;
  final Uint8List? image;
  ReceivedMessage({required this.type, this.text, this.image});
}

class WirelessServerService {
  static final WirelessServerService _instance =
      WirelessServerService._internal();
  factory WirelessServerService() => _instance;
  WirelessServerService._internal();

  ServerSocket? _server;
  final int _port = 4040;
  final List<ReceivedMessage> _messages = [];
  final List<Socket> _connectedClients = [];
  String _localIpAddress = '';
  bool _isRunning = false;

  bool get isRunning => _isRunning;
  String get localIpAddress => _localIpAddress;
  List<ReceivedMessage> get messages => List.unmodifiable(_messages);

  Future<void> start() async {
    if (_isRunning) return;
    try {
      if (!await PermissionsService.hasRequiredPermissions()) {
        final granted = await PermissionsService.requestNetworkPermissions();
        if (!granted) {
          throw Exception("Please grant network permissions in app settings");
        }
      }
      await _getLocalIpAddress();
      await _startServer();
      _isRunning = true;
    } catch (e) {
      print("Server startup error: $e");
      rethrow;
    }
  }

  Future<void> stop() async {
    _server?.close();
    for (var client in _connectedClients) {
      client.destroy();
    }
    _isRunning = false;
  }

  Future<void> _getLocalIpAddress() async {
    final info = NetworkInfo();
    String? ip = await info.getWifiIP();
    print("Local IP Address: $ip");
    _localIpAddress = ip ?? 'Unknown';
  }

  Future<void> _startServer() async {
    try {
      _server = await ServerSocket.bind(InternetAddress.anyIPv4, _port);
      print("Server running on port $_port");
      _server?.listen(_handleClientConnection);
    } catch (e) {
      print("Failed to start server: $e");
    }
  }

  void _handleClientConnection(Socket client) {
    print(
      "Connection from \${client.remoteAddress.address}:\${client.remotePort}",
    );
    _connectedClients.add(client);
    client
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen(
          (data) => _handleClientMessage(client, data),
          onDone: () => _removeClient(client),
        );
  }

  void _removeClient(Socket client) {
    _connectedClients.remove(client);
  }

  void _handleClientMessage(Socket client, String data) async {
    print("Received message: $data");
    try {
      final Map<String, dynamic> message = jsonDecode(data);
      String type = message['type'];
      dynamic content = message['data'];
      switch (type) {
        case 'image':
          await _handleImageMessage(client, content);
          break;
        case 'audio':
          await _handleAudioMessage(client, content);
          break;
        case 'audio_and_image':
          await _handleAudioAndImageMessage(client, content);
          break;
        default:
          print("Unknown message type received");
      }
    } catch (e) {
      print("Error decoding message: $e");
    }
  }

  Future<Map<String, String>> _getValidTokens() async {
    final client = ApiClient();
    final prefs = await SharedPreferences.getInstance();
    final storedRefresh = prefs.getString('refreshToken');
    if (storedRefresh != null) {
      try {
        final refreshResponse = await client.refreshToken(storedRefresh);
        final newAccess = refreshResponse.data['access'];
        final newRefresh = refreshResponse.data['refresh'];
        await client.saveTokens(newAccess, newRefresh);
        return {'access': newAccess, 'refresh': newRefresh};
      } catch (_) {}
    }
    final login = await client.loginUser('ahmed123', '123456789aa#');
    final access = login.data['access'];
    final refresh = login.data['refresh'];
    await client.saveTokens(access, refresh);
    return {'access': access, 'refresh': refresh};
  }

  Future<void> _handleImageMessage(Socket client, String? content) async {
    if (content == null) return;
    print("📷 Handling image message...");
    Uint8List imageBytes = base64Decode(content);
    _messages.add(ReceivedMessage(type: 'image', image: imageBytes));
    try {
      final geminiResponse = await GeminiHelper.generateFromImage(
        imageBytes,
        "Describe this image in 5 words.",
      );
      _sendResponseToClient(client, {'type': 'text', 'data': geminiResponse});
      print("📷 Sending Image To Server message...");
    } catch (e) {
      print("Image chat error: $e");
    }
  }

  Future<void> _handleAudioMessage(Socket client, String? content) async {
    if (content == null) return;
    print("🎤 Handling audio message...");

    Uint8List audioBytes = base64Decode(content);
    final tempFile = await _writeTempFile(audioBytes, 'audio.wav');

    final formData = FormData.fromMap({
      'audio': await MultipartFile.fromFile(
        tempFile.path,
        filename: 'audio.wav',
        contentType: MediaType('audio', 'wav'),
      ),
    });

    String transcription = "";

    try {
      final tokens = await _getValidTokens();

      // Step 1: Transcribe
      final transcriptionResponse = await ApiClient().transcribeAudio(
        tokens['access']!,
        formData,
      );
      transcription = transcriptionResponse.data['transcription'];
      print("DEBUG SERVER: transcription: $transcription");

      // Fallback to Gemini
      final geminiPrompt =
          "$transcription. Only reply with the answer and don’t add any other text or formatting. answer in english with no addinal words than the answer.";
      final geminiResponse = await GeminiHelper.generateFromText(geminiPrompt);
      print("DEBUG SERVER: geminiResponse: $geminiResponse");
      _sendResponseToClient(client, {'type': 'text', 'data': geminiResponse});
    } catch (e) {
      print("❌ Unexpected top-level error: $e");
      _sendResponseToClient(client, {
        'type': 'text',
        'data': 'Internal server error. Please try again later.',
      });
    }
  }

  Future<void> _handleAudioAndImageMessage(
    Socket client,
    String? content,
  ) async {
    if (content == null) return;
    print("🎙️🖼️ Handling audio + image message...");

    final Map<String, dynamic> data = jsonDecode(content);
    Uint8List audioBytes = base64Decode(data['audio']);
    Uint8List imageBytes = base64Decode(data['image']);

    final tempAudioFile = await _writeTempFile(audioBytes, 'audio.wav');

    final audioForm = FormData.fromMap({
      'audio': await MultipartFile.fromFile(
        tempAudioFile.path,
        filename: 'audio.wav',
        contentType: MediaType('audio', 'wav'),
      ),
    });

    String transcription = "";

    // Transcribe the audio via backend
    final tokens = await _getValidTokens();
    final transcriptionResponse = await ApiClient().transcribeAudio(
      tokens['access']!,
      audioForm,
    );
    transcription = transcriptionResponse.data['transcription'];
    print("🎤 Transcription: $transcription");

    // Use Gemini instead of server
    final prompt =
        transcription.isNotEmpty
            ? "$transcription" + " Reply with the answer only."
            : "Describe this image in 5 words.";

    final geminiResponse = await GeminiHelper.generateFromImage(
      imageBytes,
      prompt,
    );
    _sendResponseToClient(client, {'type': 'text', 'data': geminiResponse});
  }

  Future<File> _writeTempFile(Uint8List bytes, String filename) async {
    final tempDir = Directory.systemTemp;
    final file = File('${tempDir.path}/$filename');
    return await file.writeAsBytes(bytes);
  }

  void _sendResponseToClient(
    Socket client,
    Map<String, dynamic> responseMessage,
  ) {
    String jsonResponse = "${jsonEncode(responseMessage)}\n";
    client.write(jsonResponse);
    _messages.add(ReceivedMessage(type: 'text', text: responseMessage['data']));
  }
}

class GeminiHelper {
  static Future<String> generateFromImage(
    Uint8List imageBytes,
    String prompt,
  ) async {
    try {
      final apiKey = dotenv.env['API_KEY'] ?? '';
      final model = GenerativeModel(model: 'gemini-2.0-flash', apiKey: apiKey);
      final imagePart = DataPart('image/jpg', imageBytes);
      final response = await model.generateContent([
        Content.multi([TextPart(prompt), imagePart]),
      ]);
      return response.text ?? "No response from Gemini.";
    } catch (e) {
      print("Gemini fallback error: $e");
      return "Gemini failed to generate a response.";
    }
  }

  static Future<String> generateFromText(String prompt) async {
    try {
      final apiKey = dotenv.env['API_KEY'] ?? '';
      final model = GenerativeModel(model: 'gemini-2.0-flash', apiKey: apiKey);
      final response = await model.generateContent([Content.text(prompt)]);
      return response.text ?? "No response from Gemini.";
    } catch (e) {
      print("Gemini fallback error: $e");
      return "Gemini failed to generate a response.";
    }
  }
}
