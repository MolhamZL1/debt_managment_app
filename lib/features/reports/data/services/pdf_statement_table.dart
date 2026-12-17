import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import '../../../settings/domain/entities/app_currency.dart';
import '../../domain/entities/statement_transaction_entity.dart';
import 'pdf_palette.dart';
import 'pdf_table_cell.dart';
import 'report_formatting_helpers.dart';

/// Builds the repeating-header chronological ledger table for statement PDFs.
pw.Widget buildPdfStatementTable({
  required List<StatementTransactionEntity> transactions,
  required AppCurrency currency,
  required bool isRtl,
  required S l10n,
  required pw.TextDirection textDirection,
}) {
  final logicalHeaders = [
    l10n.dateColumn,
    l10n.typeColumn,
    l10n.amountColumn,
    l10n.noteColumn,
    l10n.runningBalanceColumn,
  ];
  final logicalWidths = [1.4, 1.0, 1.4, 2.2, 1.5];
  final headers = isRtl ? logicalHeaders.reversed.toList() : logicalHeaders;
  final widths = isRtl ? logicalWidths.reversed.toList() : logicalWidths;

  return pw.Table(
    border: pw.TableBorder.all(color: PdfPalette.softBorder, width: 0.6),
    columnWidths: {
      for (var i = 0; i < widths.length; i++) i: pw.FlexColumnWidth(widths[i]),
    },
    children: [
      pw.TableRow(
        repeat: true,
        decoration: pw.BoxDecoration(color: PdfPalette.emerald),
        children:
            headers
                .map(
                  (h) => buildPdfTableCell(
                    h,
                    textDirection,
                    color: PdfColors.white,
                    bold: true,
                  ),
                )
                .toList(),
      ),
      for (var i = 0; i < transactions.length; i++)
        _buildRow(transactions[i], i.isOdd, currency, isRtl, l10n, textDirection),
    ],
  );
}

pw.TableRow _buildRow(
  StatementTransactionEntity tx,
  bool isOdd,
  AppCurrency currency,
  bool isRtl,
  S l10n,
  pw.TextDirection textDirection,
) {
  final typeColor = tx.isDebt ? PdfPalette.debtRed : PdfPalette.paymentGreen;
  final cells = [
    buildPdfTableCell(
      ReportFormattingHelpers.formatTransactionDate(tx.dateText),
      textDirection,
    ),
    buildPdfTableCell(
      tx.isDebt ? l10n.debt : l10n.pay,
      textDirection,
      color: typeColor,
      bold: true,
    ),
    buildPdfTableCell(
      ReportFormattingHelpers.formatMoney(tx.amount, currency),
      textDirection,
      color: typeColor,
      bold: true,
    ),
    buildPdfTableCell(tx.description ?? '-', textDirection),
    buildPdfTableCell(
      ReportFormattingHelpers.formatMoney(tx.runningBalance, currency),
      textDirection,
      bold: true,
    ),
  ];

  return pw.TableRow(
    decoration: pw.BoxDecoration(
      color: isOdd ? PdfPalette.zebraBg : PdfColors.white,
    ),
    children: isRtl ? cells.reversed.toList() : cells,
  );
}
