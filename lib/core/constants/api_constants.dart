class ApiConstants {
  // Base URL for the Django backend
  static const String djangoBaseUrl =
      "https://worm-powerful-loudly.ngrok-free.app";

  // Endpoints for user authentication in the Django backend
  static const String login = "/api/users/login/";
  static const String register = "/api/users/register/";
  static const String logout = "/api/users/logout/";

  // Endpoints for user features in the Django backend
  static const String history = "/user/chat-history";
}
