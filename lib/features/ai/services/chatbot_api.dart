import 'package:dio/dio.dart';
import 'package:eyconic/shared/api/api_constants.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({Dio? dio}) : _dio = dio ?? Dio();

  Future<Response> chat(String accessToken, Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.djangoBaseUrl}/api/chat/',
        data: data,
        options: Options(
          headers: {'Authorization': 'Bearer $accessToken'},
          contentType: 'application/json',
        ),
      );

      return response;
    } catch (e) {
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

    return response;
  }
}
