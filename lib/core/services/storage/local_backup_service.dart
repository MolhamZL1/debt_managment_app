import 'dart:io';

import '../local_database/core/local_database_provider.dart';
import 'backup_file_handler.dart';
import 'backup_result.dart';

export 'backup_result.dart';

/// Orchestrates exporting and restoring the local SQLite database file.
class LocalBackupService {
  const LocalBackupService({
    required LocalDatabaseProvider databaseProvider,
    BackupFileHandler fileHandler = const BackupFileHandler(),
  }) : _databaseProvider = databaseProvider,
       _fileHandler = fileHandler;

  final LocalDatabaseProvider _databaseProvider;
  final BackupFileHandler _fileHandler;

  Future<LocalBackupResult> backupToPickedFile() async {
    try {
      await _databaseProvider.database;
      await _databaseProvider.checkpoint();

      final databasePath = await _databaseProvider.databasePath;
      final databaseBytes = await _fileHandler.readDatabaseBytes(databasePath);
      final savedPath = await _fileHandler.savePickedFile(
        fileName: _fileHandler.buildBackupFileName(),
        bytes: databaseBytes,
      );

      if (savedPath == null) {
        return const LocalBackupResult.failure(LocalBackupFailure.canceled);
      }
      return LocalBackupResult.success(savedPath);
    } on FileSystemException {
      return const LocalBackupResult.failure(
        LocalBackupFailure.databaseNotFound,
      );
    } catch (_) {
      return const LocalBackupResult.failure(LocalBackupFailure.unknown);
    }
  }

  Future<LocalBackupResult> restoreFromPickedFile() async {
    try {
      final pickedFile = await _fileHandler.pickBackupFile();
      if (pickedFile == null) {
        return const LocalBackupResult.failure(LocalBackupFailure.canceled);
      }
      if (!_fileHandler.isValidBackupFile(pickedFile)) {
        return const LocalBackupResult.failure(LocalBackupFailure.invalidFile);
      }

      final databasePath = await _databaseProvider.databasePath;
      await _databaseProvider.close();
      await _fileHandler.deleteSidecarFiles(databasePath);
      await _fileHandler.copyFile(pickedFile, databasePath);
      await _databaseProvider.reopen();

      return LocalBackupResult.success(databasePath);
    } catch (_) {
      await _databaseProvider.reopen();
      return const LocalBackupResult.failure(LocalBackupFailure.unknown);
    }
  }
}
