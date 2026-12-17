import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;

/// Cached asset container holding Arabic-capable Cairo fonts and the app logo.
class PdfReportAssets {
  const PdfReportAssets({
    required this.regularFont,
    required this.boldFont,
    required this.logoImage,
  });

  final pw.Font regularFont;
  final pw.Font boldFont;
  final pw.MemoryImage logoImage;
}

/// Loads and caches PDF fonts and logo assets for fast repeated exports.
class PdfFontLoader {
  PdfFontLoader._();

  static PdfReportAssets? _cached;

  static Future<PdfReportAssets> load() async {
    if (_cached != null) return _cached!;

    final regularData = await rootBundle.load(
      'assets/fonts/cairo/Cairo-Regular.ttf',
    );
    final boldData = await rootBundle.load('assets/fonts/cairo/Cairo-Bold.ttf');
    final logoData = await rootBundle.load('assets/images/sajilhalogo.png');

    _cached = PdfReportAssets(
      regularFont: pw.Font.ttf(regularData),
      boldFont: pw.Font.ttf(boldData),
      logoImage: pw.MemoryImage(logoData.buffer.asUint8List()),
    );
    return _cached!;
  }
}
