import 'package:eyconic/features/authentication/register/services/register_api.dart';
import 'package:flutter/material.dart';

class RegisterViewModel extends ChangeNotifier {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController usernameController = TextEditingController();

  final RegisterApi _registerApi = RegisterApi();

  bool _loading = false;
  bool get loading => _loading;

  bool _obscurePassword = true;
  bool get obscurePassword => _obscurePassword;

  void toggleObscurePassword() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  bool _obscureConfirmPassword = true;
  bool get obscureConfirmPassword => _obscureConfirmPassword;
  void toggleObscureConfirmPassword() {
    _obscureConfirmPassword = !_obscureConfirmPassword;
    notifyListeners();
  }

  bool _agree = false;
  bool get agree => _agree;

  void toggleAgree(bool? value) {
    _agree = value ?? false;
    notifyListeners();
  }

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> register() async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final data = {
        'first_name': firstNameController.text,
        'last_name': lastNameController.text,
        'username': usernameController.text.trim(),
        'email': emailController.text.trim(),
        'password1': passwordController.text,
        'password2': confirmPasswordController.text,
      };

      print('DEBUG MESSAGE: $data');

      final response = await _registerApi.register(data);
      if (response != null && response.statusCode == 201) {
        // Registration successful
        print('DEBUG MESSAGE: Registration successful');
      } else {
        print('DEBUG MESSAGE: Registration Failed');
      }
    } catch (e) {
      print('DEBUG MESSAGE: Registration failed: ${e.toString()}');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    usernameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
