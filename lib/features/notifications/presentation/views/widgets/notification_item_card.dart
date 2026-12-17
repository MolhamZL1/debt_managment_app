import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../domain/entities/notification_entity.dart';
import '../../../domain/entities/notification_type.dart';
import 'notification_days_badge.dart';
import 'notification_reminder_button.dart';
import 'notification_type_style.dart';

/// Card displaying a single [NotificationEntity] styled by its type.
class NotificationItemCard extends StatelessWidget {
  const NotificationItemCard({super.key, required this.notification});

  final NotificationEntity notification;

  bool get _canRemind =>
      notification.type == NotificationType.overdue &&
      notification.clientId != null &&
      (notification.remainingBalance == null ||
          notification.remainingBalance! > 0);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final style = NotificationTypeStyle.of(context, notification.type);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color:
              isDark
                  ? Colors.white.withOpacity(0.08)
                  : Colors.black.withOpacity(0.05),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: style.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(style.icon, color: style.color, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  notification.body,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isDark ? Colors.white70 : AppColors.textGrey,
                    height: 1.5,
                  ),
                ),
                if (notification.daysSince != null || _canRemind) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (notification.daysSince != null)
                        NotificationDaysBadge(
                          daysSince: notification.daysSince!,
                          color: style.color,
                        ),
                      if (_canRemind)
                        NotificationReminderButton(
                          clientId: notification.clientId!,
                          clientName: notification.clientName,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
