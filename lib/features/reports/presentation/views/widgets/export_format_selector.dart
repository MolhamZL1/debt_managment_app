import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/report_format.dart';
import 'export_format_chip.dart';

/// Toggle selector between PDF and Excel (.xlsx) report formats.
class ExportFormatSelector extends StatelessWidget {
  const ExportFormatSelector({
    super.key,
    required this.selected,
    required this.enabled,
    required this.onChanged,
  });

  final ReportFormat selected;
  final bool enabled;
  final ValueChanged<ReportFormat> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return Row(
      children: [
        Expanded(
          child: ExportFormatChip(
            label: l10n.formatPdf,
            icon: Icons.picture_as_pdf_rounded,
            accent: AppColors.error,
            isSelected: selected == ReportFormat.pdf,
            onTap: enabled ? () => onChanged(ReportFormat.pdf) : null,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ExportFormatChip(
            label: l10n.formatExcel,
            icon: Icons.table_chart_rounded,
            accent: AppColors.success,
            isSelected: selected == ReportFormat.excel,
            onTap: enabled ? () => onChanged(ReportFormat.excel) : null,
          ),
        ),
      ],
    );
  }
}
