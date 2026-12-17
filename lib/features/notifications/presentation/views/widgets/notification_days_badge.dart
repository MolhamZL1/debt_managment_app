import 'package:flutter/material.dart';

/// Displays overdue days count badge inside a notification card.
class NotificationDaysBadge extends StatelessWidget {
  const NotificationDaysBadge({
    super.key,
    required this.daysSince,
    required this.color,
  });

  final int daysSince;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$daysSince يوم',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
