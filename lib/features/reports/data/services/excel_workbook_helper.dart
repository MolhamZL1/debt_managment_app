import 'dart:typed_data';

import 'package:excel/excel.dart';

import 'excel_styles.dart';

/// Shared workbook construction and typed cell writers for Excel exports.
class ExcelWorkbookHelper {
  const ExcelWorkbookHelper._();

  /// Creates an Excel workbook with a single named sheet and working RTL flag.
  ///
  /// Re-parses the seeded workbook so `excel` 4.0.6 does not overwrite `isRTL`
  /// back to `false` during first-time worksheet XML creation.
  static ({Excel excel, Sheet sheet}) createWorkbook(
    String sheetName, {
    required bool isRtl,
  }) {
    final seed = Excel.createExcel();
    seed.rename('Sheet1', sheetName);
    final seedBytes = seed.encode();
    if (seedBytes == null) {
      throw StateError('Failed to initialize Excel sheet $sheetName');
    }
    final excel = Excel.decodeBytes(seedBytes);
    final sheet = excel[sheetName];
    sheet.isRTL = isRtl;
    return (excel: excel, sheet: sheet);
  }

  static void setText(
    Sheet sheet,
    int col,
    int row,
    String value, {
    CellStyle? style,
  }) {
    final cell = sheet.cell(
      CellIndex.indexByColumnRow(columnIndex: col, rowIndex: row),
    );
    cell.value = TextCellValue(value);
    if (style != null) cell.cellStyle = style;
  }

  static void setNumber(
    Sheet sheet,
    int col,
    int row,
    double value, {
    CellStyle? style,
  }) {
    final cell = sheet.cell(
      CellIndex.indexByColumnRow(columnIndex: col, rowIndex: row),
    );
    cell.value = DoubleCellValue(value);
    if (style != null) cell.cellStyle = style;
  }

  static void writeMetaPair(
    Sheet sheet,
    int row,
    int col,
    String label,
    String value,
    bool isRtl,
  ) {
    setText(sheet, col, row, label, style: ExcelStyles.summaryLabel(isRtl));
    setText(sheet, col + 1, row, value);
  }

  static void writeSummaryPair(
    Sheet sheet,
    int row,
    int col,
    String label,
    double value,
    ExcelColor color,
    bool isRtl, {
    ExcelColor? background,
  }) {
    setText(sheet, col, row, label, style: ExcelStyles.summaryLabel(isRtl));
    setNumber(
      sheet,
      col + 1,
      row,
      value,
      style: ExcelStyles.summaryNumber(color: color, background: background),
    );
  }

  static Uint8List encode(Excel excel, String errorMessage) {
    final bytes = excel.encode();
    if (bytes == null) throw StateError(errorMessage);
    return Uint8List.fromList(bytes);
  }
}
