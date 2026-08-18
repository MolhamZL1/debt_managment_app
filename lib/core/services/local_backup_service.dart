import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;

import 'local_database/local_database_provider.dart';

enum LocalBackupFailure { canceled, invalidFile, databaseNotFound, unknown }

class LocalBackupResult {
  const LocalBackupResult._({this.path, this.failure});

  const LocalBackupResult.success(String path) : this._(path: path);

  const LocalBackupResult.failure(LocalBackupFailure failure)
    : this._(failure: failure);

  final String? path;
  final LocalBackupFailure? failure;

  bool get isSuccess => path != null;
}

class LocalBackupService {
  const LocalBackupService({required LocalDatabaseProvider databaseProvider})
    : _databaseProvider = databaseProvider;

  final LocalDatabaseProvider _databaseProvider;

  Future<LocalBackupResult> backupToPickedFile() async {
    try {
      final backupFileName = 'sajilha_backup_${_timestamp()}.db';
      final databaseBytes = await _databaseBytes();
      final savedPath = await FilePicker.saveFile(
        dialogTitle: 'Save Sajilha backup',
        fileName: backupFileName,
        type: FileType.custom,
        allowedExtensions: ['db'],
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
      final pickedFile = await _pickBackupFile();
      if (pickedFile == null) {
        return const LocalBackupResult.failure(LocalBackupFailure.canceled);
      }

      if (!_isValidBackupFile(pickedFile)) {
        return const LocalBackupResult.failure(LocalBackupFailure.invalidFile);
      }

      final databasePath = await _databaseProvider.databasePath;
      await _databaseProvider.close();
      await _deleteSidecarFiles(databasePath);
      await File(pickedFile).copy(databasePath);
      await _databaseProvider.reopen();

      return LocalBackupResult.success(databasePath);
    } catch (_) {
      await _databaseProvider.reopen();
      return const LocalBackupResult.failure(LocalBackupFailure.unknown);
    }
  }

  Future<Uint8List> _databaseBytes() async {
    await _databaseProvider.database;
    await _databaseProvider.checkpoint();

    final databasePath = await _databaseProvider.databasePath;
    final sourceFile = File(databasePath);
    if (!await sourceFile.exists()) {
      throw const FileSystemException('Database file not found');
    }

    return sourceFile.readAsBytes();
  }

  Future<String?> _pickBackupFile() async {
    final result = await FilePicker.pickFiles(
      dialogTitle: 'Select Sajilha backup',
      type: FileType.custom,
      allowedExtensions: ['db'],
      allowMultiple: false,
    );

    return result?.files.single.path;
  }

  Future<void> _deleteSidecarFiles(String databasePath) async {
    for (final path in ['$databasePath-wal', '$databasePath-shm']) {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    }
  }

  bool _isValidBackupFile(String path) {
    final file = File(path);
    return p.extension(path).toLowerCase() == '.db' && file.existsSync();
  }

  String _timestamp() {
    final now = DateTime.now();
    String two(int value) => value.toString().padLeft(2, '0');

    return '${now.year}${two(now.month)}${two(now.day)}_'
        '${two(now.hour)}${two(now.minute)}${two(now.second)}';
  }
}
