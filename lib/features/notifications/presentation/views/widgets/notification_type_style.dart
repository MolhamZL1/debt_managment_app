import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/notification_type.dart';

/// Central UI metadata for each [NotificationType].
///
/// Add a new branch here whenever a new [NotificationType] is introduced.
class NotificationTypeStyle {
  const NotificationTypeStyle({
    required this.icon,
    required this.color,
    required this.sectionTitle,
  });

  final IconData icon;
  final Color color;
  final String sectionTitle;

  static NotificationTypeStyle of(
    BuildContext context,
    NotificationType type,
  ) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return switch (type) {
      NotificationType.overdue => NotificationTypeStyle(
        icon: Icons.warning_amber_rounded,
        color: AppColors.error,
        sectionTitle: l10n.overdueDebtsSection,
      ),
      NotificationType.backup => NotificationTypeStyle(
        icon: Icons.backup_rounded,
        color: isDark ? AppColors.primaryLight : AppColors.primary,
        sectionTitle: l10n.backupRemindersSection,
      ),
    };
  }
}
