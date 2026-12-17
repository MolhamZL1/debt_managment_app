import 'package:intl/intl.dart';

import '../../../../generated/l10n.dart';
import '../../../settings/domain/entities/app_currency.dart';
import '../../domain/entities/report_date_range.dart';
import '../../domain/entities/shop_client_summary_entity.dart';

/// Shared formatting, localization, and filename sanitization helpers for reports.
class ReportFormattingHelpers {
  const ReportFormattingHelpers._();

  static String formatMoney(num amount, AppCurrency currency) {
    final formatted = NumberFormat('#,##0.##', 'en').format(amount);
    return '$formatted ${currency.symbol}';
  }

  static String formatDateOnly(DateTime date) {
    return '${date.year}-${_two(date.month)}-${_two(date.day)}';
  }

  static String formatDateTime(DateTime date) {
    return '${formatDateOnly(date)} ${_two(date.hour)}:${_two(date.minute)}';
  }

  static String formatTransactionDate(String rawDate) {
    final parsed = DateTime.tryParse(rawDate);
    if (parsed == null) return rawDate;
    return formatDateOnly(parsed);
  }

  static String periodLabel(ReportDateRange range, S l10n) {
    return switch (range.preset) {
      ReportDatePreset.allTime => l10n.rangeAllTime,
      ReportDatePreset.last30Days => l10n.rangeLast30Days,
      ReportDatePreset.thisMonth => l10n.rangeThisMonth,
      ReportDatePreset.custom =>
        range.startDate != null && range.endDate != null
            ? l10n.fromToDates(
              formatDateOnly(range.startDate!),
              formatDateOnly(range.endDate!),
            )
            : l10n.rangeCustom,
    };
  }

  static String clientStatusLabel(ShopClientSummaryEntity client, S l10n) {
    if (client.isIndebted) return l10n.indebted;
    if (client.hasCredit) return l10n.creditBalance;
    return l10n.settled;
  }

  /// Removes unsafe path characters while keeping Arabic/Unicode letters readable.
  static String sanitizeFileSegment(String raw) {
    final cleaned = raw
        .trim()
        .replaceAll(RegExp(r'[\\/:*?"<>|]+'), '_')
        .replaceAll(RegExp(r'\s+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_|_$'), '');
    return cleaned.isEmpty ? 'client' : cleaned;
  }

  static String buildStatementFileName({
    required S l10n,
    required String clientName,
    required DateTime generatedAt,
    required String extension,
  }) {
    final safeName = sanitizeFileSegment(clientName);
    final stamp =
        '${generatedAt.year}${_two(generatedAt.month)}${_two(generatedAt.day)}';
    return '${l10n.statementFilePrefix}_${safeName}_$stamp.$extension';
  }

  static String buildSummaryFileName({
    required S l10n,
    required DateTime generatedAt,
    required String extension,
  }) {
    final stamp =
        '${generatedAt.year}${_two(generatedAt.month)}${_two(generatedAt.day)}';
    return '${l10n.summaryFilePrefix}_$stamp.$extension';
  }

  static String _two(int value) => value.toString().padLeft(2, '0');
}
