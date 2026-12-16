import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Requests local notification permission for the active platform.
Future<bool> requestNotificationPermission(
  FlutterLocalNotificationsPlugin plugin,
) async {
  final android =
      plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >();
  if (android != null) {
    return (await android.requestNotificationsPermission()) ?? false;
  }

  final ios =
      plugin
          .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin
          >();
  if (ios != null) {
    return (await ios.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        )) ??
        false;
  }

  final macos =
      plugin
          .resolvePlatformSpecificImplementation<
            MacOSFlutterLocalNotificationsPlugin
          >();
  if (macos != null) {
    return (await macos.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        )) ??
        false;
  }
  return true;
}
