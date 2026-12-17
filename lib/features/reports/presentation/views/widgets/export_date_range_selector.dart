import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/services/report_formatting_helpers.dart';
import '../../../domain/entities/report_date_range.dart';

/// Preset and custom date range selector for customer account statements.
class ExportDateRangeSelector extends StatelessWidget {
  const ExportDateRangeSelector({
    super.key,
    required this.selectedRange,
    required this.enabled,
    required this.onChanged,
  });

  final ReportDateRange selectedRange;
  final bool enabled;
  final ValueChanged<ReportDateRange> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = isDark ? AppColors.primaryLight : AppColors.primary;

    final options = [
      (ReportDatePreset.allTime, l10n.rangeAllTime),
      (ReportDatePreset.last30Days, l10n.rangeLast30Days),
      (ReportDatePreset.thisMonth, l10n.rangeThisMonth),
      (
        ReportDatePreset.custom,
        selectedRange.preset == ReportDatePreset.custom
            ? ReportFormattingHelpers.periodLabel(selectedRange, l10n)
            : l10n.rangeCustom,
      ),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children:
          options.map((option) {
            final isSelected = selectedRange.preset == option.$1;
            return ChoiceChip(
              label: Text(option.$2),
              selected: isSelected,
              selectedColor: activeColor.withOpacity(isDark ? 0.24 : 0.14),
              labelStyle: TextStyle(
                color: isSelected ? activeColor : null,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
              ),
              side: BorderSide(
                color:
                    isSelected
                        ? activeColor
                        : (isDark ? Colors.white24 : AppColors.border),
              ),
              onSelected:
                  enabled ? (_) => _handleSelect(context, option.$1) : null,
            );
          }).toList(),
    );
  }

  Future<void> _handleSelect(
    BuildContext context,
    ReportDatePreset preset,
  ) async {
    switch (preset) {
      case ReportDatePreset.allTime:
        onChanged(const ReportDateRange.allTime());
      case ReportDatePreset.last30Days:
        onChanged(ReportDateRange.last30Days());
      case ReportDatePreset.thisMonth:
        onChanged(ReportDateRange.thisMonth());
      case ReportDatePreset.custom:
        final now = DateTime.now();
        final picked = await showDateRangePicker(
          context: context,
          firstDate: DateTime(2020),
          lastDate: now,
          initialDateRange:
              selectedRange.startDate != null && selectedRange.endDate != null
                  ? DateTimeRange(
                    start: selectedRange.startDate!,
                    end: selectedRange.endDate!,
                  )
                  : DateTimeRange(
                    start: now.subtract(const Duration(days: 30)),
                    end: now,
                  ),
        );
        if (picked != null) {
          onChanged(ReportDateRange.custom(picked.start, picked.end));
        }
    }
  }
}
