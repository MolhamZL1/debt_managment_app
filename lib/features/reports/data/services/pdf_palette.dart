import 'package:pdf/pdf.dart';

/// Brand PDF colors aligned with the Sajilha visual identity.
abstract class PdfPalette {
  static final emerald = PdfColor.fromHex('#0B5D47');
  static final mint = PdfColor.fromHex('#149C77');
  static final gold = PdfColor.fromHex('#D4AF37');
  static final debtRed = PdfColor.fromHex('#DC2626');
  static final debtHighlightBg = PdfColor.fromHex('#FEF2F2');
  static final paymentGreen = PdfColor.fromHex('#10B981');
  static final zebraBg = PdfColor.fromHex('#F3F9F7');
  static final highlightBg = PdfColor.fromHex('#ECF7F3');
  static final softBorder = PdfColor.fromHex('#D6E5DF');
  static final textDark = PdfColor.fromHex('#0F1F1C');
  static final textMuted = PdfColor.fromHex('#5C6F6B');
}
