import 'package:get_it/get_it.dart';

import '../device/support_purchase_service.dart';
import '../notification/local_notification_service.dart';

/// Registers device integrations and notification scheduling services.
void registerServiceDependencies(GetIt getIt) {
  final backupReminderTask = BackupReminderTask(
    notificationService: NotificationService.instance,
  );
  getIt.registerSingleton<NotificationScheduler>(
    NotificationScheduler(
      notificationService: NotificationService.instance,
      backupReminderTask: backupReminderTask,
      tasks: [
        backupReminderTask,
        OverdueDebtTask(
          notificationService: NotificationService.instance,
          dataService: getIt.get<NotificationDataService>(),
        ),
      ],
    ),
  );
  getIt.registerSingleton<SupportPurchaseService>(SupportPurchaseService());
}
