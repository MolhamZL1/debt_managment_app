import '../../storage/local_storage_service.dart';
import '../notification_constants.dart';
import '../notification_service.dart';
import 'notification_task.dart';

/// Schedules the recurring 14-day backup reminder notification at 09:00 AM.
class BackupReminderTask implements NotificationTask {
  const BackupReminderTask({required NotificationService notificationService})
    : _notification = notificationService;

  final NotificationService _notification;

  static const Duration _interval = Duration(days: 14);
  static const String _legacyKey = 'backup_notification_scheduled';
  static const String _nextReminderKey = 'backup_next_reminder_at';

  @override
  Future<void> execute() async {
    final now = DateTime.now();
    if (await LocalStorageService.containsKey(_legacyKey)) {
      await _notification.cancel(NotificationIds.backupReminder);
      await LocalStorageService.removeItem(_legacyKey);
    }

    final storedIso = await LocalStorageService.getItem(_nextReminderKey);
    final storedDate = storedIso != null ? DateTime.tryParse(storedIso) : null;
    if (storedDate != null && storedDate.isAfter(now)) return;

    await _scheduleExact(_nextDueDate(storedDate, now));
  }

  /// Resets the reminder 14 days from now at 09:00 AM after a manual backup.
  Future<void> rescheduleFromNow() async {
    await _scheduleExact(_computeNextDate(DateTime.now()));
  }

  Future<void> _scheduleExact(DateTime targetDate) async {
    await _notification.cancel(NotificationIds.backupReminder);
    await _notification.scheduleAt(
      id: NotificationIds.backupReminder,
      title: 'تذكير بالنسخ الاحتياطي 💾',
      body: 'مر أسبوعان! قم بعمل نسخة احتياطية الآن لحماية بياناتك.',
      dateTime: targetDate,
      channelId: NotificationChannels.backupChannelId,
      channelName: NotificationChannels.backupChannelName,
      channelDescription: NotificationChannels.backupChannelDescription,
    );
    await LocalStorageService.setItem(
      _nextReminderKey,
      targetDate.toIso8601String(),
    );
  }

  DateTime _computeNextDate(DateTime from) {
    final targetDay = from.add(_interval);
    return DateTime(targetDay.year, targetDay.month, targetDay.day, 9, 0);
  }

  DateTime _nextDueDate(DateTime? previous, DateTime now) {
    if (previous == null) return _computeNextDate(now);
    var candidate = DateTime(
      previous.year,
      previous.month,
      previous.day,
      9,
      0,
    );
    while (!candidate.isAfter(now)) {
      candidate = candidate.add(_interval);
    }
    return candidate;
  }
}
