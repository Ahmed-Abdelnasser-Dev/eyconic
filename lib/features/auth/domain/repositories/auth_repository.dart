import 'package:eyconic/core/utils/result.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Result<UserEntity>> login(String username, String password);
  Future<Result<UserEntity>> register(
    String firstName,
    String lastName,
    String username,
    String password,
    String confirmPassword,
    String email,
  );
  Future<void> logout();
}
