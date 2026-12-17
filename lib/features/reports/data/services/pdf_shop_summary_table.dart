import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import '../../../settings/domain/entities/app_currency.dart';
import '../../domain/entities/shop_client_summary_entity.dart';
import 'pdf_palette.dart';
import 'pdf_table_cell.dart';
import 'report_formatting_helpers.dart';

/// Builds the repeating-header clients table for the shop-wide summary PDF.
pw.Widget buildPdfShopSummaryTable({
  required List<ShopClientSummaryEntity> clients,
  required AppCurrency currency,
  required bool isRtl,
  required S l10n,
  required pw.TextDirection textDirection,
}) {
  final logicalHeaders = [
    l10n.clientNameColumn,
    l10n.phoneColumn,
    l10n.totalDebtsLabel,
    l10n.totalPaymentsLabel,
    l10n.lastTransactionColumn,
    l10n.currentDebtColumn,
  ];
  final logicalWidths = [1.8, 1.3, 1.2, 1.2, 1.2, 1.4];
  final headers = isRtl ? logicalHeaders.reversed.toList() : logicalHeaders;
  final widths = isRtl ? logicalWidths.reversed.toList() : logicalWidths;

  return pw.Table(
    border: pw.TableBorder.all(color: PdfPalette.softBorder, width: 0.6),
    columnWidths: {for (var i = 0; i < widths.length; i++) i: pw.FlexColumnWidth(widths[i])},
    children: [
      pw.TableRow(
        repeat: true,
        decoration: pw.BoxDecoration(color: PdfPalette.emerald),
        children: headers
            .map((h) => buildPdfTableCell(h, textDirection, color: PdfColors.white, bold: true))
            .toList(),
      ),
      for (var i = 0; i < clients.length; i++)
        _buildClientRow(clients[i], i.isOdd, currency, isRtl, textDirection),
    ],
  );
}

pw.TableRow _buildClientRow(
  ShopClientSummaryEntity client,
  bool isOdd,
  AppCurrency currency,
  bool isRtl,
  pw.TextDirection textDirection,
) {
  final balanceColor = client.isIndebted ? PdfPalette.debtRed : PdfPalette.paymentGreen;
  final lastDate =
      client.lastTransactionDate != null
          ? ReportFormattingHelpers.formatTransactionDate(client.lastTransactionDate!)
          : '-';

  final cells = [
    buildPdfTableCell(client.name, textDirection, bold: true),
    buildPdfTableCell(client.phoneNumber ?? '-', textDirection),
    buildPdfTableCell(ReportFormattingHelpers.formatMoney(client.totalDebts, currency), textDirection, color: PdfPalette.debtRed),
    buildPdfTableCell(ReportFormattingHelpers.formatMoney(client.totalPayments, currency), textDirection, color: PdfPalette.paymentGreen),
    buildPdfTableCell(lastDate, textDirection),
    buildPdfTableCell(ReportFormattingHelpers.formatMoney(client.balance, currency), textDirection, color: balanceColor, bold: true),
  ];

  return pw.TableRow(
    decoration: pw.BoxDecoration(color: isOdd ? PdfPalette.zebraBg : PdfColors.white),
    children: isRtl ? cells.reversed.toList() : cells,
  );
}
