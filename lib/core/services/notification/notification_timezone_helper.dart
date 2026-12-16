import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Initializes timezone database and sets the local timezone.
Future<void> configureLocalTimeZone() async {
  tz.initializeTimeZones();
  try {
    final timeZoneInfo = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timeZoneInfo.identifier));
  } catch (_) {
    tz.setLocalLocation(tz.UTC);
  }
}

/// Converts a local [DateTime] into a [tz.TZDateTime].
tz.TZDateTime toLocalTzDateTime(DateTime dateTime) {
  return tz.TZDateTime.from(dateTime, tz.local);
}
