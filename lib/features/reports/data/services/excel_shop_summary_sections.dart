import 'package:excel/excel.dart';

import '../../../../generated/l10n.dart';
import '../../domain/entities/shop_summary_entity.dart';
import 'excel_colors.dart';
import 'excel_styles.dart';
import 'excel_workbook_helper.dart';
import 'report_formatting_helpers.dart';

/// Writes KPI summary rows and customer balance rows into a shop summary sheet.
class ExcelShopSummarySections {
  const ExcelShopSummarySections._();

  static int writeHeader({
    required Sheet sheet,
    required ShopSummaryEntity summary,
    required String currencyCode,
    required bool isRtl,
    required S l10n,
  }) {
    var row = 0;
    sheet.merge(
      CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row),
      CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: row),
    );
    ExcelWorkbookHelper.setText(
      sheet,
      0,
      row++,
      '${l10n.appName} - ${l10n.shopSummaryReport}',
      style: ExcelStyles.title(isRtl),
    );

    ExcelWorkbookHelper.writeMetaPair(sheet, row, 0, l10n.generatedAt, ReportFormattingHelpers.formatDateTime(summary.generatedAt), isRtl);
    ExcelWorkbookHelper.writeMetaPair(sheet, row, 2, l10n.currencyColumn, currencyCode, isRtl);
    row += 2;

    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 0, l10n.totalDebtsLabel, summary.totalDebts, ExcelColors.debtText, isRtl);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 2, l10n.totalPaymentsLabel, summary.totalPayments, ExcelColors.paymentText, isRtl);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row++, 4, l10n.netReceivablesLabel, summary.netReceivables, ExcelColors.emeraldBg, isRtl);

    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 0, l10n.indebtedClients, summary.indebtedClientsCount.toDouble(), ExcelColors.darkText, isRtl);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 2, l10n.settledClientsLabel, summary.settledClientsCount.toDouble(), ExcelColors.darkText, isRtl);
    return row + 2;
  }

  static void writeClients({
    required Sheet sheet,
    required int startRow,
    required ShopSummaryEntity summary,
    required String currencyCode,
    required S l10n,
  }) {
    var row = startRow;
    final headers = [
      l10n.clientNameColumn,
      l10n.phoneColumn,
      l10n.statusColumn,
      l10n.lastTransactionColumn,
      l10n.balanceColumn,
      l10n.currencyColumn,
    ];
    for (var col = 0; col < headers.length; col++) {
      ExcelWorkbookHelper.setText(sheet, col, row, headers[col], style: ExcelStyles.header());
    }
    row++;

    for (var i = 0; i < summary.clients.length; i++) {
      final client = summary.clients[i];
      final isOdd = i.isOdd;
      final color = client.isIndebted ? ExcelColors.debtText : ExcelColors.paymentText;
      final lastDate =
          client.lastTransactionDate != null
              ? ReportFormattingHelpers.formatTransactionDate(client.lastTransactionDate!)
              : '-';

      ExcelWorkbookHelper.setText(sheet, 0, row, client.name, style: ExcelStyles.textCell(isOdd: isOdd, bold: true));
      ExcelWorkbookHelper.setText(sheet, 1, row, client.phoneNumber ?? '-', style: ExcelStyles.textCell(isOdd: isOdd));
      ExcelWorkbookHelper.setText(sheet, 2, row, ReportFormattingHelpers.clientStatusLabel(client, l10n), style: ExcelStyles.textCell(isOdd: isOdd, color: color, bold: true));
      ExcelWorkbookHelper.setText(sheet, 3, row, lastDate, style: ExcelStyles.textCell(isOdd: isOdd));
      ExcelWorkbookHelper.setNumber(sheet, 4, row, client.balance, style: ExcelStyles.numberCell(isOdd: isOdd, color: color, bold: true));
      ExcelWorkbookHelper.setText(sheet, 5, row, currencyCode, style: ExcelStyles.textCell(isOdd: isOdd));
      row++;
    }
  }
}
