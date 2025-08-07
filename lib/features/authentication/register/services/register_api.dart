import 'package:dio/dio.dart';
import 'package:eyconic/shared/api/api_constants.dart';

class RegisterApi {
  final Dio _dio;

  RegisterApi({Dio? dio}) : _dio = dio ?? Dio();

  Future<Response?> register(Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.djangoBaseUrl}${ApiConstants.register}',
        data: data,
        options: Options(headers: {'Content-Type': 'application/json'}),
      );
      return response;
    } catch (e) {
      if (e is DioException) {
        print('DEBUG MESSAGE: ${e.response?.data}');
      } else {
        print('Registration failed: $e');
      }
      rethrow;
    }
  }
}
