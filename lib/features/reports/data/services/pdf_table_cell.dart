import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'pdf_palette.dart';

/// Shared padded cell widget for PDF report ledger and summary tables.
pw.Widget buildPdfTableCell(
  String value,
  pw.TextDirection textDirection, {
  PdfColor? color,
  bool bold = false,
}) {
  return pw.Padding(
    padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 6),
    child: pw.Text(
      value,
      textDirection: textDirection,
      textAlign: pw.TextAlign.center,
      style: pw.TextStyle(
        color: color ?? PdfPalette.textDark,
        fontSize: 9,
        fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
      ),
    ),
  );
}
