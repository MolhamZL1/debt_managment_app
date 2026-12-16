/// Notification channel definitions and fixed IDs.
///
/// Channels are used by Android to group notifications and let the user
/// control their importance. IDs must stay stable across releases.
abstract class NotificationChannels {
  /// Channel for backup-reminder notifications.
  static const String backupChannelId = 'backup_reminder';
  static const String backupChannelName = 'تذكير النسخ الاحتياطي';
  static const String backupChannelDescription =
      'إشعارات لتذكيرك بعمل نسخة احتياطية من بياناتك';

  /// Channel for overdue-debt notifications.
  static const String overdueChannelId = 'overdue_debt';
  static const String overdueChannelName = 'تذكير الديون المتأخرة';
  static const String overdueChannelDescription =
      'إشعارات عند تأخر عميل عن الدفع';
}

/// Fixed notification IDs.
///
/// Using stable IDs lets us update/cancel a specific notification later.
abstract class NotificationIds {
  /// The periodic backup reminder (single recurring notification).
  static const int backupReminder = 1001;

  /// Overdue-debt notifications start from this value.
  /// Each client gets [overdueBase + clientId].
  static const int overdueBase = 2000;
}
