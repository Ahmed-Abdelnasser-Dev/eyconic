import 'package:eyconic/core/usecases/usecase.dart';
import 'package:eyconic/core/utils/result.dart';
import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class LoginParams {
  final String username;
  final String password;
  LoginParams({required this.username, required this.password});
}

class LoginUseCase extends UseCase<Result<UserEntity>, LoginParams> {
  final AuthRepository repository;
  LoginUseCase(this.repository);

  @override
  Future<Result<UserEntity>> call(LoginParams params) {
    return repository.login(params.username, params.password);
  }
}
