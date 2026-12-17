import 'dart:ui';

import '../../../../generated/l10n.dart';
import '../../domain/entities/client_statement_entity.dart';
import '../../domain/entities/report_date_range.dart';
import '../../domain/entities/report_format.dart';
import '../../domain/entities/shop_summary_entity.dart';
import '../../domain/repo/reports_repo.dart';
import 'excel_shop_summary_generator.dart';
import 'excel_statement_generator.dart';
import 'pdf_shop_summary_generator.dart';
import 'pdf_statement_generator.dart';
import 'report_file_service.dart';
import 'report_formatting_helpers.dart';

/// Generates PDF or Excel report bytes and writes them to temp storage.
class ReportExportRunner {
  const ReportExportRunner({
    ReportFileService? fileService,
    PdfStatementGenerator? pdfStatement,
    PdfShopSummaryGenerator? pdfSummary,
    ExcelStatementGenerator? excelStatement,
    ExcelShopSummaryGenerator? excelSummary,
  }) : _fileService = fileService ?? const ReportFileService(),
       _pdfStatement = pdfStatement ?? const PdfStatementGenerator(),
       _pdfSummary = pdfSummary ?? const PdfShopSummaryGenerator(),
       _excelStatement = excelStatement ?? const ExcelStatementGenerator(),
       _excelSummary = excelSummary ?? const ExcelShopSummaryGenerator();

  final ReportFileService _fileService;
  final PdfStatementGenerator _pdfStatement;
  final PdfShopSummaryGenerator _pdfSummary;
  final ExcelStatementGenerator _excelStatement;
  final ExcelShopSummaryGenerator _excelSummary;

  Future<String> writeClientStatement({
    required ClientStatementEntity statement,
    required ReportDateRange dateRange,
    required ReportFormat format,
    required ReportExportContext exportContext,
  }) async {
    final l10n = await S.load(Locale(exportContext.languageCode));
    final bytes =
        format == ReportFormat.pdf
            ? await _pdfStatement.generate(
              statement: statement,
              dateRange: dateRange,
              exportContext: exportContext,
              l10n: l10n,
            )
            : await _excelStatement.generate(
              statement: statement,
              dateRange: dateRange,
              exportContext: exportContext,
              l10n: l10n,
            );
    final fileName = ReportFormattingHelpers.buildStatementFileName(
      l10n: l10n,
      clientName: statement.clientName,
      generatedAt: statement.generatedAt,
      extension: format.extension,
    );
    return _fileService.writeTempFile(fileName: fileName, bytes: bytes);
  }

  Future<String> writeShopSummary({
    required ShopSummaryEntity summary,
    required ReportFormat format,
    required ReportExportContext exportContext,
  }) async {
    final l10n = await S.load(Locale(exportContext.languageCode));
    final bytes =
        format == ReportFormat.pdf
            ? await _pdfSummary.generate(
              summary: summary,
              exportContext: exportContext,
              l10n: l10n,
            )
            : await _excelSummary.generate(
              summary: summary,
              exportContext: exportContext,
              l10n: l10n,
            );
    final fileName = ReportFormattingHelpers.buildSummaryFileName(
      l10n: l10n,
      generatedAt: summary.generatedAt,
      extension: format.extension,
    );
    return _fileService.writeTempFile(fileName: fileName, bytes: bytes);
  }
}
