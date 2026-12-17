import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import '../../../settings/domain/entities/app_currency.dart';
import '../../domain/entities/shop_summary_entity.dart';
import 'pdf_palette.dart';
import 'pdf_summary_tile.dart';
import 'report_formatting_helpers.dart';

/// Builds KPI summary rows and empty notice for the shop-wide summary PDF.
class PdfShopSummarySections {
  const PdfShopSummarySections._();

  static pw.Widget financialRow(
    ShopSummaryEntity summary,
    AppCurrency currency,
    S l10n,
  ) {
    return pw.Row(
      children: [
        buildPdfSummaryTile(
          label: l10n.totalDebtsLabel,
          value: ReportFormattingHelpers.formatMoney(
            summary.totalDebts,
            currency,
          ),
          accent: PdfPalette.debtRed,
        ),
        pw.SizedBox(width: 8),
        buildPdfSummaryTile(
          label: l10n.totalPaymentsLabel,
          value: ReportFormattingHelpers.formatMoney(
            summary.totalPayments,
            currency,
          ),
          accent: PdfPalette.paymentGreen,
        ),
        pw.SizedBox(width: 8),
        buildPdfSummaryTile(
          label: l10n.netReceivablesLabel,
          value: ReportFormattingHelpers.formatMoney(
            summary.netReceivables,
            currency,
          ),
          accent: PdfPalette.emerald,
          highlighted: true,
        ),
      ],
    );
  }

  static pw.Widget clientCountsRow(ShopSummaryEntity summary, S l10n) {
    return pw.Row(
      children: [
        buildPdfSummaryTile(
          label: l10n.indebtedClients,
          value: '${summary.indebtedClientsCount}',
          accent: PdfPalette.debtRed,
        ),
        pw.SizedBox(width: 8),
        buildPdfSummaryTile(
          label: l10n.settledClientsLabel,
          value: '${summary.settledClientsCount}',
          accent: PdfPalette.mint,
        ),
        pw.SizedBox(width: 8),
        buildPdfSummaryTile(
          label: l10n.total,
          value: '${summary.clients.length}',
          accent: PdfPalette.emerald,
        ),
      ],
    );
  }

  static pw.Widget emptyClientsNotice(S l10n) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(20),
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(color: PdfPalette.softBorder),
      ),
      child: pw.Text(
        l10n.noClients,
        style: pw.TextStyle(color: PdfPalette.textMuted, fontSize: 11),
      ),
    );
  }
}
