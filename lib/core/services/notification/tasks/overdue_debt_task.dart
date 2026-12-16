import '../../storage/local_storage_service.dart';
import '../notification_constants.dart';
import '../notification_data_service.dart';
import '../notification_service.dart';
import 'notification_task.dart';

/// Checks for clients with overdue balances and notifies at most once per 24h.
class OverdueDebtTask implements NotificationTask {
  const OverdueDebtTask({
    required NotificationService notificationService,
    required NotificationDataService dataService,
  }) : _notification = notificationService,
       _dataService = dataService;

  final NotificationService _notification;
  final NotificationDataService _dataService;

  static const Duration _cooldown = Duration(hours: 24);
  static const String _lastNotifiedKey = 'overdue_last_notified_at';

  @override
  Future<void> execute() async {
    final now = DateTime.now();
    final lastIso = await LocalStorageService.getItem(_lastNotifiedKey);
    final lastNotified = lastIso != null ? DateTime.tryParse(lastIso) : null;
    if (lastNotified != null && now.difference(lastNotified) < _cooldown) {
      return;
    }

    final overdueClients = await _dataService.fetchOverdueClients();
    if (overdueClients.isEmpty) return;

    for (final client in overdueClients) {
      final clientId = client['id'] as int;
      final clientName = client['name'] as String;
      final daysSince = client['days_since'] as int;

      await _notification.show(
        id: NotificationIds.overdueBase + clientId,
        title: 'تذكير بدين متأخر ⏰',
        body:
            '$clientName لم يسدد منذ $daysSince يوم.\nتابع معه لتحصيل المستحقات.',
        channelId: NotificationChannels.overdueChannelId,
        channelName: NotificationChannels.overdueChannelName,
        channelDescription: NotificationChannels.overdueChannelDescription,
      );
    }

    await LocalStorageService.setItem(_lastNotifiedKey, now.toIso8601String());
  }
}
