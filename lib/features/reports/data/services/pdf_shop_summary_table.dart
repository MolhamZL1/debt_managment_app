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
    l10n.statusColumn,
    l10n.lastTransactionColumn,
    l10n.balanceColumn,
  ];
  final logicalWidths = [2.0, 1.5, 1.1, 1.4, 1.5];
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
      for (var i = 0; i < clients.length; i++)
        _buildClientRow(clients[i], i.isOdd, currency, isRtl, l10n, textDirection),
    ],
  );
}

pw.TableRow _buildClientRow(
  ShopClientSummaryEntity client,
  bool isOdd,
  AppCurrency currency,
  bool isRtl,
  S l10n,
  pw.TextDirection textDirection,
) {
  final statusColor =
      client.isIndebted ? PdfPalette.debtRed : PdfPalette.paymentGreen;
  final lastDate =
      client.lastTransactionDate != null
          ? ReportFormattingHelpers.formatTransactionDate(
            client.lastTransactionDate!,
          )
          : '-';

  final cells = [
    buildPdfTableCell(client.name, textDirection, bold: true),
    buildPdfTableCell(client.phoneNumber ?? '-', textDirection),
    buildPdfTableCell(
      ReportFormattingHelpers.clientStatusLabel(client, l10n),
      textDirection,
      color: statusColor,
      bold: true,
    ),
    buildPdfTableCell(lastDate, textDirection),
    buildPdfTableCell(
      ReportFormattingHelpers.formatMoney(client.balance, currency),
      textDirection,
      color: statusColor,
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
