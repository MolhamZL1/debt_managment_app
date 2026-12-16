import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

import 'contact_picker_result.dart';

/// Helpers for requesting contact permissions and mapping platform errors.
abstract class ContactPermissionHelper {
  static Future<PermissionStatus> requestReadPermission() {
    return FlutterContacts.permissions.request(PermissionType.read);
  }

  static bool isGranted(PermissionStatus status) {
    return status == PermissionStatus.granted ||
        status == PermissionStatus.limited;
  }

  static ContactPickerFailure failureFromPermission(PermissionStatus status) {
    return switch (status) {
      PermissionStatus.permanentlyDenied || PermissionStatus.restricted =>
        ContactPickerFailure.permissionPermanentlyDenied,
      _ => ContactPickerFailure.permissionDenied,
    };
  }

  static ContactPickerFailure failureFromPlatform(PlatformException error) {
    return switch (error.code) {
      'not_available' => ContactPickerFailure.unsupported,
      'permission_denied' ||
      'PERMISSION_DENIED' => ContactPickerFailure.permissionDenied,
      _ => ContactPickerFailure.unknown,
    };
  }
}
