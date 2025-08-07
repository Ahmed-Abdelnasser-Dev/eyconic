import 'package:flutter/material.dart';
import 'package:eyconic/features/home/home_view.dart';
import 'package:eyconic/features/authentication/login/services/login_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginViewModel extends ChangeNotifier {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool get obscurePassword => _obscurePassword;

  bool _loading = false;
  bool get loading => _loading;
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void toggleObscurePassword() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  final LoginApi _loginApi = LoginApi();

  Future<void> login(BuildContext context) async {
    _loading = true;
    _errorMessage = null;
    notifyListeners();

    // Validate input
    if (usernameController.text.isEmpty || passwordController.text.isEmpty) {
      _errorMessage = 'Please fill in all fields';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_errorMessage!),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
      _loading = false;
      notifyListeners();
      return;
    }

    try {
      // Call the login API
      final tokens = await _loginApi.login(
        usernameController.text,
        passwordController.text,
      );

      if (tokens != null) {
        // Store tokens in shared preferences
        final prefs = await SharedPreferences.getInstance();

        await prefs.setString('refreshToken', tokens['refreshToken'] ?? '');
        // Feedback to the user
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Login successful!'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.green,
          ),
        );
        // Navigate to Home page
        await Future.delayed(const Duration(milliseconds: 1500));
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => HomeView()),
          (route) => false,
        );
      }
    } catch (e) {
      _errorMessage = 'Login failed: Invalid credentials';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_errorMessage!),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
