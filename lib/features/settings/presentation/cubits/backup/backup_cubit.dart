import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/backup_status.dart';
import '../../../domain/repo/settings_backup_repo.dart';

part 'backup_state.dart';

/// Cubit managing local backup creation and database restoration.
class BackupCubit extends Cubit<BackupState> {
  BackupCubit(this._backupRepo) : super(BackupInitial());

  final SettingsBackupRepo _backupRepo;

  Future<void> createBackup() async {
    if (state is BackupLoading) return;
    emit(BackupLoading(action: BackupActionType.create));

    final result = await _backupRepo.createBackup();
    result.fold(
      (failure) => emit(
        BackupError(
          action: BackupActionType.create,
          message: failure.errMessage,
        ),
      ),
      (outcome) => emit(
        outcome == BackupOutcome.completed
            ? BackupSuccess(
              action: BackupActionType.create,
              message: 'تم حفظ النسخة الاحتياطية.',
            )
            : BackupCanceled(message: 'تم إلغاء حفظ النسخة.'),
      ),
    );
  }

  Future<void> restoreBackup() async {
    if (state is BackupLoading) return;
    emit(BackupLoading(action: BackupActionType.restore));

    final result = await _backupRepo.restoreBackup();
    result.fold(
      (failure) => emit(
        BackupError(
          action: BackupActionType.restore,
          message: failure.errMessage,
        ),
      ),
      (outcome) => emit(
        outcome == BackupOutcome.completed
            ? BackupSuccess(
              action: BackupActionType.restore,
              message: 'تم استرجاع النسخة بنجاح.',
            )
            : BackupCanceled(message: 'تم إلغاء اختيار ملف النسخة.'),
      ),
    );
  }
}
