class ServerException implements Exception {
  final String message;
  ServerException([this.message = 'Server error occurred']);

  @override
  String toString() => 'ServerException: $message';
}

class NoConnectionException implements Exception {
  final String message;
  NoConnectionException([this.message = 'No internet connection']);

  @override
  String toString() => 'NoConnectionException: $message';
}
