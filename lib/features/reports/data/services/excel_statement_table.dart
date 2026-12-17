import 'package:excel/excel.dart';

import '../../../../generated/l10n.dart';
import '../../domain/entities/client_statement_entity.dart';
import 'excel_colors.dart';
import 'excel_styles.dart';
import 'excel_workbook_helper.dart';
import 'report_formatting_helpers.dart';

/// Writes chronological ledger table rows into a statement sheet.
class ExcelStatementTable {
  const ExcelStatementTable._();

  static void writeTransactions({
    required Sheet sheet,
    required int startRow,
    required ClientStatementEntity statement,
    required String currencyCode,
    required S l10n,
  }) {
    var row = startRow;
    final headers = [
      l10n.dateColumn,
      l10n.typeColumn,
      l10n.amountColumn,
      l10n.currencyColumn,
      l10n.noteColumn,
      l10n.runningBalanceColumn,
    ];
    for (var col = 0; col < headers.length; col++) {
      ExcelWorkbookHelper.setText(
        sheet,
        col,
        row,
        headers[col],
        style: ExcelStyles.header(),
      );
    }
    row++;

    for (var i = 0; i < statement.transactions.length; i++) {
      final tx = statement.transactions[i];
      final isOdd = i.isOdd;
      final color = tx.isDebt ? ExcelColors.debtText : ExcelColors.paymentText;

      ExcelWorkbookHelper.setText(
        sheet,
        0,
        row,
        ReportFormattingHelpers.formatTransactionDate(tx.dateText),
        style: ExcelStyles.textCell(isOdd: isOdd),
      );
      ExcelWorkbookHelper.setText(
        sheet,
        1,
        row,
        tx.isDebt ? l10n.debt : l10n.pay,
        style: ExcelStyles.textCell(isOdd: isOdd, color: color, bold: true),
      );
      ExcelWorkbookHelper.setNumber(
        sheet,
        2,
        row,
        tx.amount,
        style: ExcelStyles.numberCell(isOdd: isOdd, color: color, bold: true),
      );
      ExcelWorkbookHelper.setText(
        sheet,
        3,
        row,
        currencyCode,
        style: ExcelStyles.textCell(isOdd: isOdd),
      );
      ExcelWorkbookHelper.setText(
        sheet,
        4,
        row,
        tx.description ?? '-',
        style: ExcelStyles.textCell(isOdd: isOdd),
      );
      ExcelWorkbookHelper.setNumber(
        sheet,
        5,
        row,
        tx.runningBalance,
        style: ExcelStyles.numberCell(isOdd: isOdd, bold: true),
      );
      row++;
    }
  }
}
