import 'notification_type.dart';

/// Represents a single real notification item shown in the notifications view.
class NotificationEntity {
  const NotificationEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.type,
    required this.createdAt,
    this.clientId,
    this.clientName,
    this.daysSince,
    this.remainingBalance,
  });

  final int id;
  final String title;
  final String body;
  final NotificationType type;
  final DateTime createdAt;
  final int? clientId;
  final String? clientName;
  final int? daysSince;
  final double? remainingBalance;
}
