import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/entities/user_entity.dart';
import 'package:eyconic/core/utils/result.dart';

class AuthViewModel extends ChangeNotifier {
  final LoginUseCase loginUseCase;
  AuthViewModel(this.loginUseCase);

  Result<UserEntity>? _loginResult;
  Result<UserEntity>? get loginResult => _loginResult;

  bool _loading = false;
  bool get loading => _loading;

  Future<void> login(String username, String password) async {
    _loading = true;
    notifyListeners();
    final result = await loginUseCase(
      LoginParams(username: username, password: password),
    );
    _loginResult = result;

    // Store tokens if present in result.data
    if (result.isSuccess && result.data is Map<String, dynamic>) {
      final data = result.data as Map<String, dynamic>;
      final accessToken = data['access'] ?? data['accessToken'];
      final refreshToken = data['refresh'] ?? data['refreshToken'];
      if (accessToken != null && refreshToken != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('accessToken', accessToken);
        await prefs.setString('refreshToken', refreshToken);
      }
    }

    _loading = false;
    notifyListeners();
  }
}
