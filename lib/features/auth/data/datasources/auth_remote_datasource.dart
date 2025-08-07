import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  // Handles its own API logic internally; no external dependency on ApiClient in interface
  Future<UserModel> login(String username, String password);
  Future<UserModel> register(
    String firstName,
    String lastName,
    String username,
    String password,
    String confirmPassword,
    String email,
  );
}
