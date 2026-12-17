import '../../domain/entities/notification_entity.dart';
import '../../domain/entities/notification_type.dart';

/// Data model mapping raw notification records into [NotificationEntity].
class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required super.id,
    required super.title,
    required super.body,
    required super.type,
    required super.createdAt,
    super.clientId,
    super.clientName,
    super.daysSince,
    super.remainingBalance,
  });

  factory NotificationModel.fromOverdueClient(
    Map<String, dynamic> map, {
    required int idOffset,
    DateTime? createdAt,
  }) {
    final clientId = map['id'] as int;
    final clientName = map['name'] as String;
    final daysSince = map['days_since'] as int;
    final remaining = (map['remaining'] as num?)?.toDouble();

    return NotificationModel(
      id: idOffset + clientId,
      title: 'دين متأخر ⏰',
      body: '$clientName لم يسدد منذ $daysSince يوم.',
      type: NotificationType.overdue,
      createdAt: createdAt ?? DateTime.now(),
      clientId: clientId,
      clientName: clientName,
      daysSince: daysSince,
      remainingBalance: remaining,
    );
  }
}
