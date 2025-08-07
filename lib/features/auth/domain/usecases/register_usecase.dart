import 'package:eyconic/core/usecases/usecase.dart';
import 'package:eyconic/core/utils/result.dart';
import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class RegisterParams {
  final String firstName;
  final String lastName;
  final String username;
  final String password;
  final String confirmPassword;
  final String email;
  RegisterParams({
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.password,
    required this.confirmPassword,
    required this.email,
  });
}

class RegisterUseCase extends UseCase<Result<UserEntity>, RegisterParams> {
  final AuthRepository repository;
  RegisterUseCase(this.repository);

  @override
  Future<Result<UserEntity>> call(RegisterParams params) {
    return repository.register(
      params.firstName,
      params.lastName,
      params.username,
      params.password,
      params.confirmPassword,
      params.email,
    );
  }
}
