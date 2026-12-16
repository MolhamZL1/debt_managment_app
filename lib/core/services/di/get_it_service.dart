import 'package:get_it/get_it.dart';

import '../local_database/core/local_database_provider.dart';
import 'database_di.dart';
import 'features_di.dart';
import 'services_di.dart';

final getIt = GetIt.instance;

/// Initializes all singleton dependencies across database, services, and features.
Future<void> setupSingltonGetIt() async {
  if (getIt.isRegistered<LocalDatabaseProvider>()) return;

  registerDatabaseDependencies(getIt);
  registerServiceDependencies(getIt);
  registerFeatureDependencies(getIt);
}
