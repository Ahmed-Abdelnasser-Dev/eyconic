/// Base repository interface for Clean Architecture.
abstract class BaseRepository<T> {
  Future<T> fetch();
}
