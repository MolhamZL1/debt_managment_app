import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'pdf_font_loader.dart';
import 'pdf_palette.dart';

/// Builds the top emerald-and-gold executive header banner for PDF reports.
pw.Widget buildPdfHeaderBanner({
  required PdfReportAssets assets,
  required String appName,
  required String reportTitle,
  required String generatedLabel,
  String? periodLabel,
}) {
  return pw.Container(
    padding: const pw.EdgeInsets.all(16),
    decoration: pw.BoxDecoration(
      color: PdfPalette.emerald,
      borderRadius: pw.BorderRadius.circular(10),
      border: pw.Border.all(color: PdfPalette.gold, width: 1.2),
    ),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                appName,
                style: pw.TextStyle(
                  color: PdfPalette.gold,
                  fontSize: 12,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 4),
              pw.Text(
                reportTitle,
                style: pw.TextStyle(
                  color: PdfColors.white,
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 6),
              pw.Text(
                generatedLabel,
                style: const pw.TextStyle(color: PdfColors.white, fontSize: 9.5),
              ),
              if (periodLabel != null) ...[
                pw.SizedBox(height: 2),
                pw.Text(
                  periodLabel,
                  style: const pw.TextStyle(
                    color: PdfColors.white,
                    fontSize: 9.5,
                  ),
                ),
              ],
            ],
          ),
        ),
        pw.SizedBox(width: 12),
        pw.Container(
          width: 48,
          height: 48,
          padding: const pw.EdgeInsets.all(3),
          decoration: pw.BoxDecoration(
            color: PdfColors.white,
            borderRadius: pw.BorderRadius.circular(10),
          ),
          child: pw.Image(assets.logoImage),
        ),
      ],
    ),
  );
}
