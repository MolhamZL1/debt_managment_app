import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'pdf_palette.dart';

/// Builds a compact KPI summary box inside PDF reports.
pw.Widget buildPdfSummaryTile({
  required String label,
  required String value,
  required PdfColor accent,
  bool highlighted = false,
  PdfColor? highlightBg,
}) {
  return pw.Expanded(
    child: pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: pw.BoxDecoration(
        color:
            highlighted ? (highlightBg ?? PdfPalette.highlightBg) : PdfColors.white,
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(
          color: highlighted ? accent : PdfPalette.softBorder,
          width: highlighted ? 1.4 : 0.8,
        ),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            label,
            style: pw.TextStyle(color: PdfPalette.textMuted, fontSize: 9),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            value,
            style: pw.TextStyle(
              color: accent,
              fontSize: 12.5,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}
