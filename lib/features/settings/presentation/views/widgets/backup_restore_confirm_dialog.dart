import 'package:flutter/material.dart';

/// Prompts the user before replacing current database data with a backup file.
Future<bool> showBackupRestoreConfirmDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder:
        (dialogContext) => AlertDialog(
          title: const Text('استرجاع نسخة احتياطية'),
          content: const Text(
            'سيتم استبدال البيانات الحالية ببيانات ملف النسخة الاحتياطية. هل تريد المتابعة؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('استرجاع'),
            ),
          ],
        ),
  );
  return confirmed == true;
}
