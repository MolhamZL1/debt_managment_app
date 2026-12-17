import 'package:excel/excel.dart';

/// Brand Excel color constants aligned with Sajilha reports.
abstract class ExcelColors {
  static final emeraldBg = ExcelColor.fromHexString('#FF0B5D47');
  static final zebraBg = ExcelColor.fromHexString('#FFF3F9F7');
  static final summaryBg = ExcelColor.fromHexString('#FFECF7F3');
  static final debtSummaryBg = ExcelColor.fromHexString('#FFFEF2F2');
  static final debtText = ExcelColor.fromHexString('#FFDC2626');
  static final paymentText = ExcelColor.fromHexString('#FF10B981');
  static final darkText = ExcelColor.fromHexString('#FF0F1F1C');
}
