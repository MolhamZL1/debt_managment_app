import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';

/// Displays a confirmation dialog before deleting a client record.
Future<bool> showClientDeleteDialog(BuildContext context) async {
  final l10n = S.of(context);
  return await showDialog<bool>(
        context: context,
        builder:
            (dialogContext) => AlertDialog(
              title: Text(l10n.confirmDelete),
              content: Text(l10n.deleteClientQuestion),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: Text(l10n.cancel),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  child: Text(l10n.delete),
                ),
              ],
            ),
      ) ??
      false;
}
