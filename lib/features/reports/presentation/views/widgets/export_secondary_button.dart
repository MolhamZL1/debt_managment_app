import 'package:flutter/material.dart';

import '../../cubits/export_report/export_report_cubit.dart';
import 'export_action_icon.dart';

/// Outlined secondary action button used in the export report bottom sheet.
class ExportSecondaryButton extends StatelessWidget {
  const ExportSecondaryButton({
    super.key,
    required this.label,
    required this.kind,
    required this.icon,
    required this.color,
    required this.activeLoadingAction,
    required this.onAction,
  });

  final String label;
  final ExportActionKind kind;
  final IconData icon;
  final Color color;
  final ExportActionKind? activeLoadingAction;
  final ValueChanged<ExportActionKind> onAction;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: activeLoadingAction != null ? null : () => onAction(kind),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withOpacity(0.55)),
        padding: const EdgeInsets.symmetric(vertical: 12),
      ),
      icon: ExportActionIcon(
        kind: kind,
        activeLoadingAction: activeLoadingAction,
        icon: icon,
        color: color,
      ),
      label: Text(label),
    );
  }
}
