import 'package:dartz/dartz.dart';
import 'package:open_filex/open_filex.dart';

import 'package:debt_managment_app/core/errors/failures.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/services/report_file_service.dart';
import '../../../data/services/whatsapp_summary_launcher.dart';
import '../../../domain/entities/client_statement_entity.dart';
import '../../../domain/entities/report_format.dart';
import '../../../domain/repo/reports_repo.dart';
import 'export_report_cubit.dart';

/// Dispatches share, open, save, and WhatsApp actions into `ExportReportState`.
class ExportReportDispatcher {
  const ExportReportDispatcher({
    ReportFileService? fileService,
    WhatsappSummaryLauncher? whatsappLauncher,
  }) : _fileService = fileService ?? const ReportFileService(),
       _whatsappLauncher = whatsappLauncher ?? const WhatsappSummaryLauncher();

  final ReportFileService _fileService;
  final WhatsappSummaryLauncher _whatsappLauncher;

  Future<ExportReportState> launchWhatsapp({
    required ClientStatementEntity statement,
    required ReportExportContext exportContext,
    required S l10n,
  }) async {
    final ok = await _whatsappLauncher.launch(
      statement: statement,
      exportContext: exportContext,
      l10n: l10n,
    );
    return ok
        ? ExportReportSuccess(action: ExportActionKind.whatsappSummary)
        : ExportReportError(l10n.reportFailed);
  }

  Future<ExportReportState> resolveFileResult({
    required Either<Failure, String> fileResult,
    required ExportActionKind action,
    required ReportFormat format,
    required String shareText,
  }) async {
    return fileResult.fold(
      (f) => ExportReportError(f.errMessage),
      (path) => dispatch(
        action: action,
        filePath: path,
        format: format,
        shareText: shareText,
      ),
    );
  }

  Future<ExportReportSuccess> dispatch({
    required ExportActionKind action,
    required String filePath,
    required ReportFormat format,
    required String shareText,
  }) async {
    switch (action) {
      case ExportActionKind.share:
        await _fileService.shareFile(filePath: filePath, format: format, text: shareText);
        return ExportReportSuccess(action: action);
      case ExportActionKind.open:
        final res = await _fileService.openFile(filePath);
        return ExportReportSuccess(
          action: action,
          messageKind: res.type == ResultType.done ? null : ExportMessageKind.openFailed,
        );
      case ExportActionKind.save:
        final saved = await _fileService.saveFile(filePath: filePath, format: format);
        return ExportReportSuccess(
          action: action,
          messageKind: saved != null ? ExportMessageKind.saved : ExportMessageKind.saveCanceled,
        );
      case ExportActionKind.whatsappSummary:
        return ExportReportSuccess(action: action);
    }
  }
}
