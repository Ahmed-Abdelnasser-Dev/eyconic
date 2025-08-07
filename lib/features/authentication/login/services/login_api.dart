import 'package:dio/dio.dart';
import 'package:eyconic/shared/api/api_constants.dart';

class LoginApi {
  final Dio _dio;

  LoginApi({Dio? dio}) : _dio = dio ?? Dio();

  Future<Map<String, dynamic>?> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.djangoBaseUrl}${ApiConstants.login}',
        data: {'username': username, 'password': password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );
      return response.data;
    } catch (e) {
      if (e is DioException) {
        print('DEBUG MESSAGE: ${e.response?.data}');
      }

      rethrow;
    }
  }
}
