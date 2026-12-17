/// Preset date filter options for customer account statements.
enum ReportDatePreset { allTime, last30Days, thisMonth, custom }

/// Selected date filter window for a customer account statement.
class ReportDateRange {
  const ReportDateRange({
    required this.preset,
    this.startDate,
    this.endDate,
  });

  const ReportDateRange.allTime()
    : preset = ReportDatePreset.allTime,
      startDate = null,
      endDate = null;

  factory ReportDateRange.last30Days() {
    final now = DateTime.now();
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    final start = DateTime(
      now.year,
      now.month,
      now.day,
    ).subtract(const Duration(days: 29));
    return ReportDateRange(
      preset: ReportDatePreset.last30Days,
      startDate: start,
      endDate: todayEnd,
    );
  }

  factory ReportDateRange.thisMonth() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1);
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    return ReportDateRange(
      preset: ReportDatePreset.thisMonth,
      startDate: start,
      endDate: todayEnd,
    );
  }

  factory ReportDateRange.custom(DateTime from, DateTime to) {
    final start = DateTime(from.year, from.month, from.day);
    final end = DateTime(to.year, to.month, to.day, 23, 59, 59);
    return ReportDateRange(
      preset: ReportDatePreset.custom,
      startDate: start,
      endDate: end,
    );
  }

  final ReportDatePreset preset;
  final DateTime? startDate;
  final DateTime? endDate;

  bool contains(DateTime date) {
    if (startDate != null && date.isBefore(startDate!)) return false;
    if (endDate != null && date.isAfter(endDate!)) return false;
    return true;
  }
}
