import 'package:get_it/get_it.dart';

import '../local_database/core/database_service.dart';
import '../local_database/core/local_database_provider.dart';
import '../local_database/core/local_database_service.dart';
import '../local_database/queries/local_report_queries.dart';
import '../notification/notification_data_service.dart';
import '../storage/local_backup_service.dart';

/// Registers local SQLite database providers, data services, and backup service.
void registerDatabaseDependencies(GetIt getIt) {
  final localDatabaseProvider = LocalDatabaseProvider();
  getIt.registerSingleton<LocalDatabaseProvider>(localDatabaseProvider);
  getIt.registerSingleton<LocalDatabaseService>(
    LocalDatabaseService(provider: localDatabaseProvider),
  );
  getIt.registerSingleton<DatabaseService>(getIt.get<LocalDatabaseService>());
  getIt.registerSingleton<LocalBackupService>(
    LocalBackupService(databaseProvider: localDatabaseProvider),
  );
  getIt.registerSingleton<NotificationDataService>(
    NotificationDataService(databaseProvider: localDatabaseProvider),
  );
  getIt.registerSingleton<LocalReportQueries>(
    LocalReportQueries(() => localDatabaseProvider.database),
  );
}
