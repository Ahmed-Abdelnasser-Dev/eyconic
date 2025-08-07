import 'package:dio/dio.dart';
import 'package:eyconic/core/constants/api_constants.dart';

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

  // Chat (text or image)
  Future<Response> chat(String accessToken, Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.djangoBaseUrl}/api/chat/',
        data: data,
        options: Options(headers: {'Authorization': 'Bearer $accessToken'}),
      );
      print('DEBUG SERVER: chat response: \\${response.data}');
      return response;
    } catch (e) {
      print('DEBUG SERVER: chat error: \\${e.toString()}');
      rethrow;
    }
  }

  // User Registration
  Future<Response> registerUser(Map<String, dynamic> data) async {
    final response = await _dio.post(
      '${ApiConstants.djangoBaseUrl}/api/users/register/',
      data: data,
      options: Options(headers: {'Content-Type': 'application/json'}),
    );
    print('DEBUG SERVER: registerUser response: \\${response.data}');
    return response;
  }
}
