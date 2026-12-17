import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import '../../domain/entities/client_statement_entity.dart';
import 'pdf_palette.dart';

/// Builds the client metadata box and empty-state notice for statement PDFs.
class PdfStatementSections {
  const PdfStatementSections._();

  static pw.Widget clientInfoCard(ClientStatementEntity statement, S l10n) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        color: PdfPalette.zebraBg,
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(color: PdfPalette.softBorder, width: 0.8),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            '${l10n.clientName}: ${statement.clientName}',
            style: pw.TextStyle(
              color: PdfPalette.textDark,
              fontSize: 12,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          if (statement.phoneNumber != null) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              '${l10n.phoneColumn}: ${statement.phoneNumber}',
              style: pw.TextStyle(color: PdfPalette.textMuted, fontSize: 10),
            ),
          ],
          if (statement.address != null) ...[
            pw.SizedBox(height: 4),
            pw.Text(
              '${l10n.addressColumn}: ${statement.address}',
              style: pw.TextStyle(color: PdfPalette.textMuted, fontSize: 10),
            ),
          ],
        ],
      ),
    );
  }

  static pw.Widget emptyNotice(S l10n) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(20),
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(
        borderRadius: pw.BorderRadius.circular(8),
        border: pw.Border.all(color: PdfPalette.softBorder),
      ),
      child: pw.Text(
        l10n.noTransactionsInRange,
        style: pw.TextStyle(color: PdfPalette.textMuted, fontSize: 11),
      ),
    );
  }
}
