import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../reports/presentation/views/widgets/export_report_bottom_sheet.dart';

/// Top bar inside the client's Account Statement tab to export PDF/Excel.
class ClientExportStatementBar extends StatelessWidget {
  const ClientExportStatementBar({
    super.key,
    required this.clientId,
    this.clientName,
    this.clientPhone,
  });

  final int clientId;
  final String? clientName;
  final String? clientPhone;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.primaryLight : AppColors.primary;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed:
              () => showExportReportBottomSheet(
                context,
                clientId: clientId,
                clientName: clientName,
                clientPhone: clientPhone,
              ),
          style: OutlinedButton.styleFrom(
            foregroundColor: accent,
            side: BorderSide(color: accent.withOpacity(0.45)),
            padding: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: const Icon(Icons.picture_as_pdf_outlined, size: 19),
          label: Text('${l10n.exportStatement} (PDF / Excel)'),
        ),
      ),
    );
  }
}
