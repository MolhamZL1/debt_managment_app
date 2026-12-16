import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Builds platform-specific [NotificationDetails] for local notifications.
NotificationDetails buildNotificationDetails({
  required String channelId,
  required String channelName,
  String? channelDescription,
}) {
  return NotificationDetails(
    android: AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );
}
