import 'package:provider/provider.dart';
import 'package:eyconic/core/network/api_client.dart';
import 'data/datasources/auth_remote_datasource_impl.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/usecases/login_usecase.dart';
import 'domain/repositories/auth_repository.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'package:eyconic/features/auth/domain/usecases/register_usecase.dart';

final authProviders = [
  Provider<ApiClient>(create: (_) => ApiClient()),
  Provider<AuthRemoteDataSource>(
    create: (context) => AuthRemoteDataSourceImpl(context.read<ApiClient>()),
  ),
  Provider<AuthRepository>(
    create:
        (context) => AuthRepositoryImpl(context.read<AuthRemoteDataSource>()),
  ),
  Provider<LoginUseCase>(
    create: (context) => LoginUseCase(context.read<AuthRepository>()),
  ),
  Provider<RegisterUseCase>(
    create: (context) => RegisterUseCase(context.read<AuthRepository>()),
  ),
];
