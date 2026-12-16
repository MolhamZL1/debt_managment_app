import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/backup_status.dart';

/// Contract for creating and restoring local database backups.
abstract class SettingsBackupRepo {
  Future<Either<Failure, BackupOutcome>> createBackup();

  Future<Either<Failure, BackupOutcome>> restoreBackup();
}
