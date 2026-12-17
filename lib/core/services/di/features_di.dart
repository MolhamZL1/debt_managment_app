import 'package:get_it/get_it.dart';

import '../../../features/auth/data/repo/auth_repo_imp.dart';
import '../../../features/auth/domain/repo/auth_repo.dart';
import '../../../features/clientes/data/repo/client_repo_imp.dart';
import '../../../features/clientes/data/repo/debt_client_repo_imp.dart';
import '../../../features/clientes/data/repo/payment_client_repo_imp.dart';
import '../../../features/clientes/data/repo/transaction_client_repo_imp.dart';
import '../../../features/clientes/domain/repo/clientes_repo.dart';
import '../../../features/clientes/domain/repo/debt_client_repo.dart';
import '../../../features/clientes/domain/repo/payment_client_repo.dart';
import '../../../features/clientes/domain/repo/transaction_client_repo.dart';
import '../../../features/home/data/repo/home_view_repo_imp.dart';
import '../../../features/home/domain/repo/home_view_repo.dart';
import '../../../features/main/data/repo/ClientSearchDropDownRepoImp.dart';
import '../../../features/main/domain/repo/ClientSearchDropDown_repo.dart';
import '../../../features/notifications/data/repo/notifications_repo_imp.dart';
import '../../../features/notifications/data/sources/overdue_notification_source.dart';
import '../../../features/notifications/domain/repo/notifications_repo.dart';
import '../../../features/reports/data/repo/reports_repo_imp.dart';
import '../../../features/reports/domain/repo/reports_repo.dart';
import '../../../features/settings/data/repo/settings_backup_repo_imp.dart';
import '../../../features/settings/domain/repo/settings_backup_repo.dart';
import '../../../features/support/data/repo/support_repo_imp.dart';
import '../../../features/support/domain/repo/support_repo.dart';
import '../../../features/transactions/data/repo/transaction_repo_imp.dart';
import '../../../features/transactions/domain/repo/transaction_repo.dart';
import '../device/support_purchase_service.dart';
import '../engagement/engagement_tracker.dart';
import '../local_database/core/database_service.dart';
import '../local_database/queries/local_report_queries.dart';
import '../notification/local_notification_service.dart';
import '../storage/local_backup_service.dart';

/// Registers all feature repository implementations.
void registerFeatureDependencies(GetIt getIt) {
  final databaseService = getIt.get<DatabaseService>();

  getIt.registerSingleton<NotificationsRepo>(
    NotificationsRepoImp(
      sources: [
        OverdueNotificationSource(
          notificationDataService: getIt.get<NotificationDataService>(),
        ),
      ],
    ),
  );
  getIt.registerSingleton<SettingsBackupRepo>(
    SettingsBackupRepoImp(
      localBackupService: getIt.get<LocalBackupService>(),
      notificationScheduler: getIt.get<NotificationScheduler>(),
    ),
  );
  getIt.registerSingleton<SupportRepo>(
    SupportRepoImp(
      supportPurchaseService: getIt.get<SupportPurchaseService>(),
      engagementTracker: getIt.get<EngagementTracker>(),
    ),
  );
  getIt.registerSingleton<AuthRepo>(AuthRepoImp(databaseService: databaseService));
  getIt.registerSingleton<ClientesRepo>(
    ClientRepoImp(databaseService: databaseService),
  );
  getIt.registerSingleton<DebtClientRepo>(
    DebtClientRepoImp(databaseService: databaseService),
  );
  getIt.registerSingleton<PaymentClientRepo>(
    PaymentClientRepoImp(databaseService: databaseService),
  );
  getIt.registerSingleton<TransactionClientRepo>(
    TransactionClientRepoImp(databaseService: databaseService),
  );
  getIt.registerSingleton<TransactionRepo>(
    TransactionRepoImp(databaseService: databaseService),
  );
  getIt.registerSingleton<ClientSearchDropDownRepo>(
    ClientSearchDropdownRepoImpl(databaseService: databaseService),
  );
  getIt.registerSingleton<HomeViewRepo>(
    HomeViewRepoImp(databaseService: databaseService),
  );
  getIt.registerSingleton<ReportsRepo>(
    ReportsRepoImp(reportQueries: getIt.get<LocalReportQueries>()),
  );
}
