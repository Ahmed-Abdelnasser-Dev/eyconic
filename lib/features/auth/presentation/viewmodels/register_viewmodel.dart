import 'package:flutter/material.dart';
import '../../domain/usecases/register_usecase.dart';
import '../../domain/entities/user_entity.dart';
import 'package:eyconic/core/utils/result.dart';

class RegisterViewModel extends ChangeNotifier {
  final RegisterUseCase registerUseCase;
  RegisterViewModel(this.registerUseCase);

  Result<UserEntity>? _registerResult;
  Result<UserEntity>? get registerResult => _registerResult;

  bool _loading = false;
  bool get loading => _loading;

  Future<void> register(
    String firstName,
    String lastName,
    String username,
    String password,
    String confirmPassword,
    String email,
  ) async {
    _loading = true;
    notifyListeners();
    final params = RegisterParams(
      firstName: firstName,
      lastName: lastName,
      username: username.trim(),
      password: password,
      confirmPassword: confirmPassword,
      email: email.trim(),
    );
    final result = await registerUseCase(params);
    _registerResult = result;
    _loading = false;
    notifyListeners();
  }
}
