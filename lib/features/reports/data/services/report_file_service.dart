import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/entities/report_format.dart';

/// Writes generated report bytes to temp files and dispatches share/open/save.
class ReportFileService {
  const ReportFileService();

  Future<String> writeTempFile({
    required String fileName,
    required Uint8List bytes,
  }) async {
    final tempDir = await getTemporaryDirectory();
    final reportsDir = Directory(p.join(tempDir.path, 'sajilha_reports'));
    if (!await reportsDir.exists()) {
      await reportsDir.create(recursive: true);
    }

    final filePath = p.join(reportsDir.path, fileName);
    final file = File(filePath);
    await file.writeAsBytes(bytes, flush: true);
    return filePath;
  }

  Future<void> shareFile({
    required String filePath,
    required ReportFormat format,
    required String text,
  }) async {
    await Share.shareXFiles(
      [XFile(filePath, mimeType: format.mimeType)],
      text: text,
    );
  }

  Future<OpenResult> openFile(String filePath) {
    return OpenFilex.open(filePath);
  }

  /// Saves a copy via Scoped Storage / native save dialog without storage permissions.
  Future<String?> saveFile({
    required String filePath,
    required ReportFormat format,
  }) async {
    final bytes = await File(filePath).readAsBytes();
    final fileName = p.basename(filePath);
    return FilePicker.saveFile(
      dialogTitle: fileName,
      fileName: fileName,
      type: FileType.custom,
      allowedExtensions: [format.extension],
      bytes: bytes,
    );
  }
}
