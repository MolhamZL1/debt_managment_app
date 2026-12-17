import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import '../../domain/entities/client_statement_entity.dart';
import '../../domain/entities/report_date_range.dart';
import '../../domain/repo/reports_repo.dart';
import 'pdf_font_loader.dart';
import 'pdf_footer.dart';
import 'pdf_header_banner.dart';
import 'pdf_statement_sections.dart';
import 'pdf_statement_summary_row.dart';
import 'pdf_statement_table.dart';
import 'report_formatting_helpers.dart';

/// Builds a styled multi-page PDF for a single customer's account statement.
class PdfStatementGenerator {
  const PdfStatementGenerator();

  Future<Uint8List> generate({
    required ClientStatementEntity statement,
    required ReportDateRange dateRange,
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
                reportTitle: l10n.clientAccountStatement,
                generatedLabel:
                    '${l10n.generatedAt}: ${ReportFormattingHelpers.formatDateTime(statement.generatedAt)}',
                periodLabel:
                    '${l10n.periodLabel}: ${ReportFormattingHelpers.periodLabel(dateRange, l10n)}',
              ),
              pw.SizedBox(height: 12),
              PdfStatementSections.clientInfoCard(statement, l10n),
              pw.SizedBox(height: 12),
              buildPdfStatementSummaryRow(
                statement,
                exportContext.currency,
                l10n,
              ),
              pw.SizedBox(height: 16),
              if (statement.transactions.isEmpty)
                PdfStatementSections.emptyNotice(l10n)
              else
                buildPdfStatementTable(
                  transactions: statement.transactions,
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
