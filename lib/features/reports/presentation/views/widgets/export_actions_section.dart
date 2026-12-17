import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/export_report/export_report_cubit.dart';
import 'export_action_icon.dart';
import 'export_secondary_button.dart';

/// Primary Share/Open/Save buttons plus optional WhatsApp balance summary.
class ExportActionsSection extends StatelessWidget {
  const ExportActionsSection({
    super.key,
    required this.activeLoadingAction,
    required this.hasValidPhone,
    required this.onAction,
  });

  final ExportActionKind? activeLoadingAction;
  final bool hasValidPhone;
  final ValueChanged<ExportActionKind> onAction;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.primaryLight : AppColors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton.icon(
          onPressed:
              activeLoadingAction != null
                  ? null
                  : () => onAction(ExportActionKind.share),
          icon: ExportActionIcon(
            kind: ExportActionKind.share,
            activeLoadingAction: activeLoadingAction,
            icon: Icons.share_rounded,
            color: Colors.white,
          ),
          label: Text(l10n.shareFile),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: ExportSecondaryButton(
                label: l10n.openFile,
                kind: ExportActionKind.open,
                icon: Icons.open_in_new_rounded,
                color: accent,
                activeLoadingAction: activeLoadingAction,
                onAction: onAction,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ExportSecondaryButton(
                label: l10n.saveFile,
                kind: ExportActionKind.save,
                icon: Icons.save_alt_rounded,
                color: accent,
                activeLoadingAction: activeLoadingAction,
                onAction: onAction,
              ),
            ),
          ],
        ),
        if (hasValidPhone) ...[
          const SizedBox(height: 12),
          ExportSecondaryButton(
            label: l10n.sendSummaryWhatsapp,
            kind: ExportActionKind.whatsappSummary,
            icon: Icons.chat_outlined,
            color: AppColors.accentGold,
            activeLoadingAction: activeLoadingAction,
            onAction: onAction,
          ),
          const SizedBox(height: 6),
          Text(
            l10n.whatsappAttachHint,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: isDark ? Colors.white60 : AppColors.textGrey,
            ),
          ),
        ],
      ],
    );
  }
}
