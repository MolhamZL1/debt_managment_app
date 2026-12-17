import 'package:flutter/material.dart';

import '../../cubits/export_report/export_report_cubit.dart';

/// Icon or loading spinner for an export action button.
class ExportActionIcon extends StatelessWidget {
  const ExportActionIcon({
    super.key,
    required this.kind,
    required this.activeLoadingAction,
    required this.icon,
    required this.color,
  });

  final ExportActionKind kind;
  final ExportActionKind? activeLoadingAction;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (activeLoadingAction == kind) {
      return SizedBox(
        width: 18,
        height: 18,
        child: CircularProgressIndicator(strokeWidth: 2, color: color),
      );
    }
    return Icon(icon, size: 19);
  }
}
