import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;

/// Handles file system and picker operations for `.db` database backups.
class BackupFileHandler {
  const BackupFileHandler();

  String buildBackupFileName() => 'sajilha_backup_${_timestamp()}.db';

  Future<Uint8List> readDatabaseBytes(String databasePath) async {
    final sourceFile = File(databasePath);
    if (!await sourceFile.exists()) {
      throw const FileSystemException('Database file not found');
    }
    return sourceFile.readAsBytes();
  }

  Future<String?> savePickedFile({
    required String fileName,
    required Uint8List bytes,
  }) {
    return FilePicker.saveFile(
      dialogTitle: 'Save Sajilha backup',
      fileName: fileName,
      type: FileType.custom,
      allowedExtensions: ['db'],
      bytes: bytes,
    );
  }

  Future<String?> pickBackupFile() async {
    final result = await FilePicker.pickFiles(
      dialogTitle: 'Select Sajilha backup',
      type: FileType.custom,
      allowedExtensions: ['db'],
      allowMultiple: false,
    );
    return result?.files.single.path;
  }

  bool isValidBackupFile(String path) {
    return p.extension(path).toLowerCase() == '.db' && File(path).existsSync();
  }

  Future<void> deleteSidecarFiles(String databasePath) async {
    for (final path in ['$databasePath-wal', '$databasePath-shm']) {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    }
  }

  Future<void> copyFile(String sourcePath, String destinationPath) async {
    await File(sourcePath).copy(destinationPath);
  }

  String _timestamp() {
    final now = DateTime.now();
    String two(int value) => value.toString().padLeft(2, '0');
    return '${now.year}${two(now.month)}${two(now.day)}_'
        '${two(now.hour)}${two(now.minute)}${two(now.second)}';
  }
}
