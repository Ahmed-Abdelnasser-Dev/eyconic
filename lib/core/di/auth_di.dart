import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:eyconic/features/auth/domain/usecases/login_usecase.dart';
import 'package:eyconic/features/auth/domain/usecases/register_usecase.dart';
import 'package:eyconic/features/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:eyconic/features/auth/presentation/viewmodels/register_viewmodel.dart';
import 'package:eyconic/features/auth/domain/repositories/auth_repository.dart';

/// Dependency Injection for Auth Feature
/// Provides all necessary providers for Auth (Login/Register)
final List<SingleChildWidget> authProviders = [
  Provider<LoginUseCase>(
    create: (context) => LoginUseCase(context.read<AuthRepository>()),
  ),
  Provider<RegisterUseCase>(
    create: (context) => RegisterUseCase(context.read<AuthRepository>()),
  ),
];

ChangeNotifierProvider<AuthViewModel> provideAuthViewModel(
  BuildContext context,
) {
  return ChangeNotifierProvider<AuthViewModel>(
    create: (_) => AuthViewModel(context.read<LoginUseCase>()),
  );
}

ChangeNotifierProvider<RegisterViewModel> provideRegisterViewModel(
  BuildContext context,
) {
  return ChangeNotifierProvider<RegisterViewModel>(
    create: (_) => RegisterViewModel(context.read<RegisterUseCase>()),
  );
}
