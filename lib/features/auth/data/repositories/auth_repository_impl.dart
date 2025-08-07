import 'package:eyconic/core/utils/result.dart';
import 'package:eyconic/core/errors/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<UserEntity>> login(String username, String password) async {
    try {
      final user = await remoteDataSource.login(username, password);
      return Result.success(user);
    } catch (e) {
      return Result.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Result<UserEntity>> register(
    String firstName,
    String lastName,
    String username,
    String password,
    String confirmPassword,
    String email,
  ) async {
    try {
      final user = await remoteDataSource.register(
        firstName,
        lastName,
        username,
        password,
        confirmPassword,
        email,
      );
      return Result.success(user);
    } catch (e) {
      return Result.failure(ServerFailure(e.toString()));
    }
  }

  @override
  Future<void> logout() async {
    // Implement logout logic, e.g., clear tokens, call API, etc.
    // await remoteDataSource.logout();
  }
}
