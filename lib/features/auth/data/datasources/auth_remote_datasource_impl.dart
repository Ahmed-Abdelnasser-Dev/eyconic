import 'package:eyconic/core/network/api_client.dart';
import '../models/user_model.dart';
import 'auth_remote_datasource.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;
  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<UserModel> login(String username, String password) async {
    final response = await apiClient.loginUser(username, password);
    return UserModel.fromJson(response.data);
  }

  @override
  Future<UserModel> register(
    String firstName,
    String lastName,
    String username,
    String password,
    String confirmPassword,
    String email,
  ) async {
    final data = {
      'first_name': firstName,
      'last_name': lastName,
      'username': username.trim(),
      'email': email.trim(),
      'password1': password,
      'password2': confirmPassword,
    };
    final response = await apiClient.registerUser(data);
    return UserModel.fromJson(response.data);
  }
}
