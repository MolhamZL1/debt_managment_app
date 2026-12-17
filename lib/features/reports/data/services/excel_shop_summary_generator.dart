import 'dart:typed_data';

import '../../../../generated/l10n.dart';
import '../../domain/entities/shop_summary_entity.dart';
import '../../domain/repo/reports_repo.dart';
import 'excel_shop_summary_sections.dart';
import 'excel_workbook_helper.dart';

/// Generates an `.xlsx` shop-wide summary report across all customers.
class ExcelShopSummaryGenerator {
  const ExcelShopSummaryGenerator();

  Future<Uint8List> generate({
    required ShopSummaryEntity summary,
    required ReportExportContext exportContext,
    required S l10n,
  }) async {
    final isRtl = exportContext.languageCode == 'ar';
    final workbook = ExcelWorkbookHelper.createWorkbook(
      'Summary',
      isRtl: isRtl,
    );

    final tableStartRow = ExcelShopSummarySections.writeHeader(
      sheet: workbook.sheet,
      summary: summary,
      currencyCode: exportContext.currency.code,
      isRtl: isRtl,
      l10n: l10n,
    );

    ExcelShopSummarySections.writeClients(
      sheet: workbook.sheet,
      startRow: tableStartRow,
      summary: summary,
      currencyCode: exportContext.currency.code,
      l10n: l10n,
    );

    const widths = [24.0, 18.0, 14.0, 15.0, 15.0, 16.0, 16.0, 12.0];
    for (var col = 0; col < widths.length; col++) {
      workbook.sheet.setColumnWidth(col, widths[col]);
    }

    return ExcelWorkbookHelper.encode(
      workbook.excel,
      'Failed to encode Excel summary',
    );
  }
}
