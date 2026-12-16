import 'notification_service.dart';
import 'tasks/backup_reminder_task.dart';
import 'tasks/notification_task.dart';

/// Coordinates registered [NotificationTask]s at startup and after user actions.
class NotificationScheduler {
  const NotificationScheduler({
    required NotificationService notificationService,
    required List<NotificationTask> tasks,
    BackupReminderTask? backupReminderTask,
  }) : _notification = notificationService,
       _tasks = tasks,
       _backupReminderTask = backupReminderTask;

  final NotificationService _notification;
  final List<NotificationTask> _tasks;
  final BackupReminderTask? _backupReminderTask;

  /// Requests permission and executes all registered notification tasks.
  Future<void> initAll() async {
    try {
      final granted = await _notification.requestPermission();
      if (!granted) return;

      for (final task in _tasks) {
        await task.execute();
      }
    } catch (_) {
      // Never block app usage if notification scheduling fails on a device.
    }
  }

  /// Resets the backup reminder 14 days from now after a successful backup.
  Future<void> rescheduleBackupReminderFromNow() async {
    try {
      final backupTask = _backupReminderTask;
      if (backupTask == null) return;
      final granted = await _notification.requestPermission();
      if (!granted) return;

      await backupTask.rescheduleFromNow();
    } catch (_) {
      // Ignore notification scheduling errors after backup succeeds.
    }
  }
}
