import 'dart:async';

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/services/notification/local_notification_service.dart';
import '../../../../core/services/storage/local_backup_service.dart';
import '../../domain/entities/backup_status.dart';
import '../../domain/repo/settings_backup_repo.dart';

/// Repository connecting settings backup actions to [LocalBackupService].
class SettingsBackupRepoImp implements SettingsBackupRepo {
  const SettingsBackupRepoImp({
    required this.localBackupService,
    this.notificationScheduler,
  });

  final LocalBackupService localBackupService;
  final NotificationScheduler? notificationScheduler;

  @override
  Future<Either<Failure, BackupOutcome>> createBackup() async {
    final result = await localBackupService.backupToPickedFile();
    if (result.isSuccess) {
      if (notificationScheduler != null) {
        unawaited(notificationScheduler!.rescheduleBackupReminderFromNow());
      }
      return const Right(BackupOutcome.completed);
    }
    if (result.failure == LocalBackupFailure.canceled) {
      return const Right(BackupOutcome.canceled);
    }
    return Left(ServerFailure(errMessage: _backupErrorMessage(result.failure)));
  }

  @override
  Future<Either<Failure, BackupOutcome>> restoreBackup() async {
    final result = await localBackupService.restoreFromPickedFile();
    if (result.isSuccess) {
      return const Right(BackupOutcome.completed);
    }
    if (result.failure == LocalBackupFailure.canceled) {
      return const Right(BackupOutcome.canceled);
    }
    return Left(ServerFailure(errMessage: _restoreErrorMessage(result.failure)));
  }

  String _backupErrorMessage(LocalBackupFailure? failure) {
    return switch (failure) {
      LocalBackupFailure.databaseNotFound =>
        'لم يتم العثور على ملف قاعدة البيانات الحالي.',
      _ => 'حدث خطأ أثناء إنشاء النسخة الاحتياطية. حاول مرة أخرى.',
    };
  }

  String _restoreErrorMessage(LocalBackupFailure? failure) {
    return switch (failure) {
      LocalBackupFailure.invalidFile => 'الملف المختار غير صالح. اختر ملف .db.',
      LocalBackupFailure.databaseNotFound =>
        'لم يتم العثور على ملف قاعدة البيانات الحالي.',
      _ =>
        'حدث خطأ أثناء استرجاع النسخة الاحتياطية. تأكد من الملف وحاول مرة أخرى.',
    };
  }
}
