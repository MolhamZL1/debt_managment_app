import 'package:excel/excel.dart';

import '../../../../generated/l10n.dart';
import '../../domain/entities/client_statement_entity.dart';
import '../../domain/entities/report_date_range.dart';
import 'excel_colors.dart';
import 'excel_styles.dart';
import 'excel_workbook_helper.dart';
import 'report_formatting_helpers.dart';

/// Writes header metadata and KPI summary totals into a statement sheet.
class ExcelStatementSections {
  const ExcelStatementSections._();

  static int writeHeader({
    required Sheet sheet,
    required ClientStatementEntity statement,
    required ReportDateRange dateRange,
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
      '${l10n.appName} - ${l10n.clientAccountStatement}',
      style: ExcelStyles.title(isRtl),
    );

    final generated = ReportFormattingHelpers.formatDateTime(statement.generatedAt);
    ExcelWorkbookHelper.writeMetaPair(sheet, row, 0, l10n.clientName, statement.clientName, isRtl);
    ExcelWorkbookHelper.writeMetaPair(sheet, row++, 2, l10n.generatedAt, generated, isRtl);

    if (statement.phoneNumber != null || statement.address != null) {
      if (statement.phoneNumber != null) {
        ExcelWorkbookHelper.writeMetaPair(sheet, row, 0, l10n.phoneColumn, statement.phoneNumber!, isRtl);
      }
      if (statement.address != null) {
        ExcelWorkbookHelper.writeMetaPair(sheet, row, 2, l10n.addressColumn, statement.address!, isRtl);
      }
      row++;
    }

    final period = ReportFormattingHelpers.periodLabel(dateRange, l10n);
    ExcelWorkbookHelper.writeMetaPair(sheet, row, 0, l10n.periodLabel, period, isRtl);
    ExcelWorkbookHelper.writeMetaPair(sheet, row, 2, l10n.currencyColumn, currencyCode, isRtl);
    row += 2;

    final hasDebt = statement.netBalance > 0;
    final balanceColor = hasDebt ? ExcelColors.debtText : ExcelColors.paymentText;
    final balanceBg = hasDebt ? ExcelColors.debtSummaryBg : ExcelColors.summaryBg;
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 0, l10n.totalDebtsLabel, statement.totalDebts, ExcelColors.debtText, isRtl, background: ExcelColors.debtSummaryBg);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 2, l10n.totalPaymentsLabel, statement.totalPayments, ExcelColors.paymentText, isRtl);
    ExcelWorkbookHelper.writeSummaryPair(sheet, row, 4, l10n.netBalanceLabel, statement.netBalance, balanceColor, isRtl, background: balanceBg);
    return row + 2;
  }
}
