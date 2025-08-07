/// Base class for all use cases.
abstract class UseCase<Type, Params> {
  Future<Type> call(Params params);
}

/// NoParams can be used for use cases that don't require parameters.
class NoParams {}
