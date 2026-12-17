import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import '../../domain/entities/shop_summary_entity.dart';
import '../../domain/repo/reports_repo.dart';
import 'pdf_font_loader.dart';
import 'pdf_footer.dart';
import 'pdf_header_banner.dart';
import 'pdf_shop_summary_sections.dart';
import 'pdf_shop_summary_table.dart';
import 'report_formatting_helpers.dart';

/// Builds a multi-page PDF summary report across all customers in the shop.
class PdfShopSummaryGenerator {
  const PdfShopSummaryGenerator();

  Future<Uint8List> generate({
    required ShopSummaryEntity summary,
    required ReportExportContext exportContext,
    required S l10n,
  }) async {
    final assets = await PdfFontLoader.load();
    final isRtl = exportContext.languageCode == 'ar';
    final textDirection = isRtl ? pw.TextDirection.rtl : pw.TextDirection.ltr;

    final doc = pw.Document(
      theme: pw.ThemeData.withFont(
        base: assets.regularFont,
        bold: assets.boldFont,
      ),
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        textDirection: textDirection,
        footer: (ctx) => buildPdfFooter(ctx, l10n),
        build:
            (_) => [
              buildPdfHeaderBanner(
                assets: assets,
                appName: l10n.appName,
                reportTitle: l10n.shopSummaryReport,
                generatedLabel:
                    '${l10n.generatedAt}: ${ReportFormattingHelpers.formatDateTime(summary.generatedAt)}',
                periodLabel:
                    '${l10n.periodLabel}: ${ReportFormattingHelpers.periodLabel(summary.dateRange, l10n)}',
              ),
              pw.SizedBox(height: 12),
              PdfShopSummarySections.financialRow(
                summary,
                exportContext.currency,
                l10n,
              ),
              pw.SizedBox(height: 8),
              PdfShopSummarySections.clientCountsRow(
                summary,
                exportContext.currency,
                l10n,
              ),
              pw.SizedBox(height: 16),
              if (summary.clients.isEmpty)
                PdfShopSummarySections.emptyClientsNotice(l10n)
              else
                buildPdfShopSummaryTable(
                  clients: summary.clients,
                  currency: exportContext.currency,
                  isRtl: isRtl,
                  l10n: l10n,
                  textDirection: textDirection,
                ),
            ],
      ),
    );

    return doc.save();
  }
}
