import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../generated/l10n.dart';
import '../../../domain/entities/report_date_range.dart';
import '../../../domain/entities/report_format.dart';
import '../../../domain/repo/reports_repo.dart';
import 'export_report_dispatcher.dart';

part 'export_report_state.dart';

/// Coordinates generating, sharing, opening, and saving PDF/Excel reports.
class ExportReportCubit extends Cubit<ExportReportState> {
  ExportReportCubit({
    required ReportsRepo reportsRepo,
    ExportReportDispatcher? dispatcher,
  }) : _reportsRepo = reportsRepo,
       _dispatcher = dispatcher ?? const ExportReportDispatcher(),
       super(ExportReportInitial());

  final ReportsRepo _reportsRepo;
  final ExportReportDispatcher _dispatcher;

  Future<void> export({
    required ExportActionKind action,
    required ReportFormat format,
    required ReportDateRange dateRange,
    required ReportExportContext exportContext,
    int? clientId,
  }) async {
    emit(ExportReportLoading(action));
    try {
      final l10n = await S.load(Locale(exportContext.languageCode));
      final nextState =
          clientId != null
              ? await _exportClient(action, clientId, format, dateRange, exportContext, l10n)
              : await _exportShopSummary(action, format, dateRange, exportContext, l10n);
      emit(nextState);
    } catch (e) {
      emit(ExportReportError(e.toString()));
    }
  }

  Future<ExportReportState> _exportClient(
    ExportActionKind action,
    int clientId,
    ReportFormat format,
    ReportDateRange dateRange,
    ReportExportContext exportContext,
    S l10n,
  ) async {
    final dataRes = await _reportsRepo.getClientStatement(clientId: clientId, dateRange: dateRange);
    return dataRes.fold((f) => ExportReportError(f.errMessage), (statement) async {
      if (action == ExportActionKind.whatsappSummary) {
        return _dispatcher.launchWhatsapp(statement: statement, exportContext: exportContext, l10n: l10n);
      }
      final fileRes = await _reportsRepo.exportClientStatement(
        statement: statement,
        dateRange: dateRange,
        format: format,
        exportContext: exportContext,
      );
      return _dispatcher.resolveFileResult(
        fileResult: fileRes,
        action: action,
        format: format,
        shareText: '${l10n.clientAccountStatement} - ${statement.clientName}',
      );
    });
  }

  Future<ExportReportState> _exportShopSummary(
    ExportActionKind action,
    ReportFormat format,
    ReportDateRange dateRange,
    ReportExportContext exportContext,
    S l10n,
  ) async {
    final dataRes = await _reportsRepo.getShopSummary(dateRange: dateRange);
    return dataRes.fold((f) => ExportReportError(f.errMessage), (summary) async {
      final fileRes = await _reportsRepo.exportShopSummary(
        summary: summary,
        format: format,
        exportContext: exportContext,
      );
      return _dispatcher.resolveFileResult(
        fileResult: fileRes,
        action: action,
        format: format,
        shareText: '${l10n.appName} - ${l10n.shopSummaryReport}',
      );
    });
  }
}
