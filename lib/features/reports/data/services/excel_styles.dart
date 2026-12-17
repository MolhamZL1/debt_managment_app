import 'package:excel/excel.dart';

import 'excel_colors.dart';

/// Shared cell styles for Excel worksheets.
class ExcelStyles {
  const ExcelStyles._();

  static CellStyle title(bool isRtl) => CellStyle(
    fontColorHex: ExcelColor.white,
    backgroundColorHex: ExcelColors.emeraldBg,
    bold: true,
    fontSize: 13,
    horizontalAlign: isRtl ? HorizontalAlign.Right : HorizontalAlign.Left,
    verticalAlign: VerticalAlign.Center,
  );

  static CellStyle header() => CellStyle(
    fontColorHex: ExcelColor.white,
    backgroundColorHex: ExcelColors.emeraldBg,
    bold: true,
    fontSize: 11,
    horizontalAlign: HorizontalAlign.Center,
    verticalAlign: VerticalAlign.Center,
  );

  static CellStyle summaryLabel(bool isRtl) => CellStyle(
    fontColorHex: ExcelColors.darkText,
    backgroundColorHex: ExcelColors.summaryBg,
    bold: true,
    fontSize: 10,
    horizontalAlign: isRtl ? HorizontalAlign.Right : HorizontalAlign.Left,
    verticalAlign: VerticalAlign.Center,
  );

  static CellStyle summaryNumber({
    ExcelColor? color,
    ExcelColor? background,
  }) => CellStyle(
    fontColorHex: color ?? ExcelColors.darkText,
    backgroundColorHex: background ?? ExcelColors.summaryBg,
    bold: true,
    fontSize: 11,
    horizontalAlign: HorizontalAlign.Center,
    verticalAlign: VerticalAlign.Center,
    numberFormat: NumFormat.standard_4,
  );

  static CellStyle textCell({
    required bool isOdd,
    ExcelColor? color,
    bool bold = false,
  }) => CellStyle(
    fontColorHex: color ?? ExcelColors.darkText,
    backgroundColorHex: isOdd ? ExcelColors.zebraBg : ExcelColor.none,
    bold: bold,
    fontSize: 10,
    horizontalAlign: HorizontalAlign.Center,
    verticalAlign: VerticalAlign.Center,
    textWrapping: TextWrapping.WrapText,
  );

  static CellStyle numberCell({
    required bool isOdd,
    ExcelColor? color,
    bool bold = false,
  }) => CellStyle(
    fontColorHex: color ?? ExcelColors.darkText,
    backgroundColorHex: isOdd ? ExcelColors.zebraBg : ExcelColor.none,
    bold: bold,
    fontSize: 10,
    horizontalAlign: HorizontalAlign.Center,
    verticalAlign: VerticalAlign.Center,
    numberFormat: NumFormat.standard_4,
  );
}
