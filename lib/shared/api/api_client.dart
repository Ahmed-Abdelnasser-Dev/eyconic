import 'package:dio/dio.dart';
import 'package:eyconic/shared/api/api_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:eyconic/features/ai/widgets/chat_bubble/chat_bubble_model.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({Dio? dio}) : _dio = dio ?? Dio();

  Future<Response> logout(String accessToken, String refreshToken) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.djangoBaseUrl}${ApiConstants.logout}',
        data: {'refresh': refreshToken},
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      print('DEBUG SERVER: logout response: \\${response.data}');
      return response;
    } catch (e) {
      print('DEBUG SERVER: logout error: \\${e.toString()}');
      rethrow;
    }
  }

  // Check if the server is online
  Future<bool> isServerOnline() async {
    try {
      final response = await _dio.get('${ApiConstants.djangoBaseUrl}/');
      print('DEBUG SERVER: isServerOnline response: \\${response.data}');
      return response.statusCode == 200;
    } catch (e) {
      print('DEBUG SERVER: isServerOnline error: \\${e.toString()}');
      return false;
    }
  }

  // User Login
  Future<Response> loginUser(String username, String password) async {
    final response = await _dio.post(
      '${ApiConstants.djangoBaseUrl}/api/users/login/',
      data: {'username': username, 'password': password},
    );
    print('DEBUG SERVER: loginUser response: \\${response.data}');
    return response;
  }

  // Token Refresh
  Future<Response> refreshToken(String refreshToken) async {
    final response = await _dio.post(
      '${ApiConstants.djangoBaseUrl}/api/users/token/refresh/',
      data: {'refresh': refreshToken},
    );
    print('DEBUG SERVER: refreshToken response: \\${response.data}');
    return response;
  }

  Future<Response> chat(String accessToken, dynamic data) async {
    try {
      final isMultipart = data is FormData;

      final response = await _dio.post(
        '${ApiConstants.djangoBaseUrl}/api/chat/',
        data: data,
        options: Options(
          headers: {'Authorization': 'Bearer $accessToken'},
          contentType: isMultipart ? 'multipart/form-data' : 'application/json',
        ),
      );

      print('DEBUG SERVER: chat response: ${response.data}');
      return response;
    } catch (e) {
      print('DEBUG SERVER: chat error: ${e.toString()}');
      rethrow;
    }
  }

  // Streaming Chat
  Future<Response> chatStream(
    String accessToken,
    Map<String, dynamic> data,
  ) async {
    final response = await _dio.post(
      '${ApiConstants.djangoBaseUrl}/api/chat-stream/',
      data: data,
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );
    print('DEBUG SERVER: chatStream response: \\${response.data}');
    return response;
  }

  // Chat History
  Future<Response> getChatHistory(String accessToken) async {
    final response = await _dio.get(
      '${ApiConstants.djangoBaseUrl}/api/chat-history/',
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );
    print('DEBUG SERVER: getChatHistory response: \\${response.data}');
    return response;
  }

  // Delete Chat
  Future<Response> deleteChat(String accessToken, String chatId) async {
    final response = await _dio.delete(
      '${ApiConstants.djangoBaseUrl}/api/chat/$chatId/delete/',
      options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
    );
    print('DEBUG SERVER: deleteChat response: \\${response.data}');
    return response;
  }

  // Transcribe Audio
  Future<Response> transcribeAudio(
    String accessToken,
    FormData audioData,
  ) async {
    final response = await _dio.post(
      '${ApiConstants.djangoBaseUrl}/api/transcribe-audio/',
      data: audioData,
      options: Options(
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'multipart/form-data',
        },
      ),
    );

    final transcription = response.data['transcription'];
    print('DEBUG SERVER: transcription: $transcription');

    return response;
  }

  // User Registration
  Future<Response> registerUser(String username, String password) async {
    final response = await _dio.post(
      '${ApiConstants.djangoBaseUrl}${ApiConstants.register}',
      data: {'username': username, 'password': password},
    );
    print('DEBUG SERVER: registerUser response: \\${response.data}');
    return response;
  }

  // Store tokens
  Future<void> saveTokens(String accessToken, String refreshToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('accessToken', accessToken);
    await prefs.setString('refreshToken', refreshToken);
  }

  // Load tokens
  Future<Map<String, String?>> loadTokens() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'accessToken': prefs.getString('accessToken'),
      'refreshToken': prefs.getString('refreshToken'),
    };
  }

  // Clear tokens
  Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
    await prefs.remove('refreshToken');
  }

  Future<Response> sendMessage(
    String accessToken,
    ChatBubbleModel message,
    //TODO Request Tokkens and use them in the request
  ) async {
    if (message.text != null) {
      return await chat(accessToken, {'prompt': message.text});
    }

    if (message.imageFile != null) {
      final bytes = await message.imageFile!.readAsBytes();
      final base64Image = base64Encode(bytes);
      return await chat(accessToken, {
        'prompt': 'describe this image',
        'image': base64Image,
      });
    }

    if (message.audioFile != null) {
      final bytes = await message.audioFile!.readAsBytes();
      final formData = FormData.fromMap({
        'audio': MultipartFile.fromBytes(bytes, filename: 'audio.wav'),
      });
      return await transcribeAudio(accessToken, formData);
    }

    throw Exception('Unsupported message type.');
  }
}
