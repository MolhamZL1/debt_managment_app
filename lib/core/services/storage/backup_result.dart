/// Failure causes during local SQLite backup or restore operations.
enum LocalBackupFailure { canceled, invalidFile, databaseNotFound, unknown }

/// Outcome of a local database backup or restore operation.
class LocalBackupResult {
  const LocalBackupResult._({this.path, this.failure});

  const LocalBackupResult.success(String path) : this._(path: path);

  const LocalBackupResult.failure(LocalBackupFailure failure)
    : this._(failure: failure);

  final String? path;
  final LocalBackupFailure? failure;

  bool get isSuccess => path != null;
}
