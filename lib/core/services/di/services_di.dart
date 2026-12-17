import 'package:get_it/get_it.dart';

import '../ads/ads_service.dart';
import '../device/rating_service.dart';
import '../device/support_purchase_service.dart';
import '../engagement/engagement_prompt_coordinator.dart';
import '../engagement/engagement_tracker.dart';
import '../notification/local_notification_service.dart';

/// Registers device integrations, ads, engagement, and notification services.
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
  final tracker = EngagementTracker();
  final ratingService = RatingService();
  getIt.registerSingleton<EngagementTracker>(tracker);
  getIt.registerSingleton<RatingService>(ratingService);
  getIt.registerSingleton<EngagementPromptCoordinator>(
    EngagementPromptCoordinator(tracker: tracker, ratingService: ratingService),
  );
  getIt.registerSingleton<AdsService>(AdsService(engagementTracker: tracker));
  getIt.registerSingleton<SupportPurchaseService>(SupportPurchaseService());
}
