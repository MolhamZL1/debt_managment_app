import 'dart:typed_data';

import '../../../../generated/l10n.dart';
import '../../domain/entities/client_statement_entity.dart';
import '../../domain/entities/report_date_range.dart';
import '../../domain/repo/reports_repo.dart';
import 'excel_statement_sections.dart';
import 'excel_statement_table.dart';
import 'excel_workbook_helper.dart';

/// Generates an `.xlsx` customer account statement with numeric currency cells.
class ExcelStatementGenerator {
  const ExcelStatementGenerator();

  Future<Uint8List> generate({
    required ClientStatementEntity statement,
    required ReportDateRange dateRange,
    required ReportExportContext exportContext,
    required S l10n,
  }) async {
    final isRtl = exportContext.languageCode == 'ar';
    final workbook = ExcelWorkbookHelper.createWorkbook(
      'Statement',
      isRtl: isRtl,
    );

    final tableStartRow = ExcelStatementSections.writeHeader(
      sheet: workbook.sheet,
      statement: statement,
      dateRange: dateRange,
      currencyCode: exportContext.currency.code,
      isRtl: isRtl,
      l10n: l10n,
    );

    ExcelStatementTable.writeTransactions(
      sheet: workbook.sheet,
      startRow: tableStartRow,
      statement: statement,
      currencyCode: exportContext.currency.code,
      l10n: l10n,
    );

    const widths = [16.0, 14.0, 16.0, 12.0, 32.0, 18.0];
    for (var col = 0; col < widths.length; col++) {
      workbook.sheet.setColumnWidth(col, widths[col]);
    }

    return ExcelWorkbookHelper.encode(
      workbook.excel,
      'Failed to encode Excel statement',
    );
  }
}
