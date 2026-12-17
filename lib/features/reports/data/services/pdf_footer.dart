import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import 'pdf_palette.dart';

/// Builds the PDF page footer with localized app name and page numbers.
pw.Widget buildPdfFooter(pw.Context context, S l10n) {
  return pw.Container(
    margin: const pw.EdgeInsets.only(top: 8),
    padding: const pw.EdgeInsets.only(top: 6),
    decoration: pw.BoxDecoration(
      border: pw.Border(
        top: pw.BorderSide(color: PdfPalette.softBorder, width: 0.7),
      ),
    ),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: [
        pw.Text(
          l10n.appName,
          style: pw.TextStyle(color: PdfPalette.textMuted, fontSize: 9),
        ),
        pw.Text(
          l10n.pageOfPages(context.pageNumber, context.pagesCount),
          style: pw.TextStyle(color: PdfPalette.textMuted, fontSize: 9),
        ),
      ],
    ),
  );
}
