import '../../domain/entities/notification_entity.dart';
import '../../domain/entities/notification_type.dart';

/// Pluggable data source producing real notifications for a specific [type].
abstract class NotificationSource {
  NotificationType get type;

  Future<List<NotificationEntity>> fetch();
}
