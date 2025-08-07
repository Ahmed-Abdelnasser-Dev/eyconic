import '../errors/failures.dart';

/// A simple Result type for handling success/failure generically.
class Result<T> {
  final T? data;
  final Failure? error;
  final bool isSuccess;

  Result.success(this.data) : error = null, isSuccess = true;

  Result.failure(this.error) : data = null, isSuccess = false;
}
