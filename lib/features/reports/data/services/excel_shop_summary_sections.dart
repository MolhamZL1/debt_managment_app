import 'package:excel/excel.dart';

import '../../../../generated/l10n.dart';
import '../../domain/entities/report_date_range.dart';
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
    final isFiltered = summary.dateRange.preset != ReportDatePreset.allTime;
    sheet.merge(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: row), CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: row));
    ExcelWorkbookHelper.setText(sheet, 0, row++, '${l10n.appName} - ${l10n.shopSummaryReport}', style: ExcelStyles.title(isRtl));

    ExcelWorkbookHelper.writeMetaPair(sheet, row, 0, l10n.generatedAt, ReportFormattingHelpers.formatDateTime(summary.generatedAt), isRtl);
    ExcelWorkbookHelper.writeMetaPair(sheet, row, 2, l10n.periodLabel, ReportFormattingHelpers.periodLabel(summary.dateRange, l10n), isRtl);
    ExcelWorkbookHelper.writeMetaPair(sheet, row, 4, l10n.currencyColumn, currencyCode, isRtl);
    row += 2;

    final hasDebt = summary.netReceivables > 0;
    final remColor = hasDebt ? ExcelColors.debtText : ExcelColors.paymentText;
    final remBg = hasDebt ? ExcelColors.debtSummaryBg : ExcelColors.summaryBg;
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 0, isFiltered ? l10n.periodDebtsLabel : l10n.totalDebtsLabel, summary.totalDebts, ExcelColors.debtText, isRtl, background: ExcelColors.debtSummaryBg);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 2, isFiltered ? l10n.periodPaymentsLabel : l10n.totalPaymentsLabel, summary.totalPayments, ExcelColors.paymentText, isRtl);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row++, 4, l10n.netReceivablesLabel, summary.netReceivables, remColor, isRtl, background: remBg);

    final movePositive = summary.netPeriodMovement > 0;
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 0, l10n.indebtedClients, summary.indebtedClientsCount.toDouble(), ExcelColors.debtText, isRtl, background: ExcelColors.debtSummaryBg);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 2, l10n.settledClientsLabel, summary.settledClientsCount.toDouble(), ExcelColors.paymentText, isRtl);
    if (isFiltered) {
      ExcelWorkbookHelper.writeSummaryPair(sheet, row, 4, l10n.netPeriodMovementLabel, summary.netPeriodMovement, movePositive ? ExcelColors.debtText : ExcelColors.paymentText, isRtl, background: movePositive ? ExcelColors.debtSummaryBg : ExcelColors.summaryBg);
    }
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
      l10n.totalDebtsLabel,
      l10n.totalPaymentsLabel,
      l10n.lastTransactionColumn,
      l10n.currentDebtColumn,
      l10n.currencyColumn,
    ];
    for (var col = 0; col < headers.length; col++) {
      ExcelWorkbookHelper.setText(sheet, col, row, headers[col], style: ExcelStyles.header());
    }
    row++;

    for (var i = 0; i < summary.clients.length; i++) {
      final client = summary.clients[i];
      final isOdd = i.isOdd;
      final balanceColor = client.isIndebted ? ExcelColors.debtText : ExcelColors.paymentText;
      final lastDate = client.lastTransactionDate != null ? ReportFormattingHelpers.formatTransactionDate(client.lastTransactionDate!) : '-';

      ExcelWorkbookHelper.setText(sheet, 0, row, client.name, style: ExcelStyles.textCell(isOdd: isOdd, bold: true));
      ExcelWorkbookHelper.setText(sheet, 1, row, client.phoneNumber ?? '-', style: ExcelStyles.textCell(isOdd: isOdd));
      ExcelWorkbookHelper.setText(sheet, 2, row, ReportFormattingHelpers.clientStatusLabel(client, l10n), style: ExcelStyles.textCell(isOdd: isOdd, color: balanceColor, bold: true));
      ExcelWorkbookHelper.setNumber(sheet, 3, row, client.totalDebts, style: ExcelStyles.numberCell(isOdd: isOdd, color: ExcelColors.debtText));
      ExcelWorkbookHelper.setNumber(sheet, 4, row, client.totalPayments, style: ExcelStyles.numberCell(isOdd: isOdd, color: ExcelColors.paymentText));
      ExcelWorkbookHelper.setText(sheet, 5, row, lastDate, style: ExcelStyles.textCell(isOdd: isOdd));
      ExcelWorkbookHelper.setNumber(sheet, 6, row, client.balance, style: ExcelStyles.numberCell(isOdd: isOdd, color: balanceColor, bold: true));
      ExcelWorkbookHelper.setText(sheet, 7, row, currencyCode, style: ExcelStyles.textCell(isOdd: isOdd));
      row++;
    }
  }
}
