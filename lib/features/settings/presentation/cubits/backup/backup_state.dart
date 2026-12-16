part of 'backup_cubit.dart';

@immutable
sealed class BackupState {}

final class BackupInitial extends BackupState {}

final class BackupLoading extends BackupState {
  BackupLoading({required this.action});

  final BackupActionType action;
}

final class BackupSuccess extends BackupState {
  BackupSuccess({required this.action, required this.message});

  final BackupActionType action;
  final String message;
}

final class BackupCanceled extends BackupState {
  BackupCanceled({required this.message});

  final String message;
}

final class BackupError extends BackupState {
  BackupError({required this.action, required this.message});

  final BackupActionType action;
  final String message;
}
