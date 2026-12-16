import '../../../../core/services/notification/notification_constants.dart';
import '../../../../core/services/notification/notification_data_service.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/entities/notification_type.dart';
import '../model/notification_model.dart';
import 'notification_source.dart';

/// Produces real overdue-debt notifications from [NotificationDataService].
class OverdueNotificationSource implements NotificationSource {
  const OverdueNotificationSource({required this.notificationDataService});

  final NotificationDataService notificationDataService;

  @override
  NotificationType get type => NotificationType.overdue;

  @override
  Future<List<NotificationEntity>> fetch() async {
    final rows = await notificationDataService.fetchOverdueClients();
    final now = DateTime.now();
    return rows
        .map(
          (row) => NotificationModel.fromOverdueClient(
            row,
            idOffset: NotificationIds.overdueBase,
            createdAt: now,
          ),
        )
        .toList();
  }
}
