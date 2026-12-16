import 'package:flutter/material.dart';

import '../../../domain/entities/notification_entity.dart';
import '../../../domain/entities/notification_type.dart';
import 'notification_item_card.dart';
import 'notification_type_style.dart';
import 'notifications_empty.dart';
import 'notifications_hero.dart';

/// Displays active notifications dynamically grouped by [NotificationType].
class NotificationsViewBody extends StatelessWidget {
  const NotificationsViewBody({super.key, required this.notifications});

  final List<NotificationEntity> notifications;

  @override
  Widget build(BuildContext context) {
    if (notifications.isEmpty) {
      return const NotificationsEmpty();
    }

    final grouped = <NotificationType, List<NotificationEntity>>{};
    for (final item in notifications) {
      grouped.putIfAbsent(item.type, () => []).add(item);
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        NotificationsHero(count: notifications.length),
        const SizedBox(height: 16),
        for (final entry in grouped.entries) ...[
          Text(
            NotificationTypeStyle.of(context, entry.key).sectionTitle,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          ...entry.value.map((n) => NotificationItemCard(notification: n)),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}
