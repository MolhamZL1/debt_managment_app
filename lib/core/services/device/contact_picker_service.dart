import 'package:flutter/services.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

import 'contact_permission_helper.dart';
import 'contact_picker_result.dart';
import 'phone_number_normalizer.dart';

export 'contact_picker_result.dart';

/// Picks a contact from the native address book and returns normalized data.
class ContactPickerService {
  const ContactPickerService();

  Future<ContactPickerResult> pickContact() async {
    try {
      final status = await ContactPermissionHelper.requestReadPermission();
      if (!ContactPermissionHelper.isGranted(status)) {
        return ContactPickerResult.failure(
          ContactPermissionHelper.failureFromPermission(status),
        );
      }

      final contact = await FlutterContacts.native.showPicker(
        properties: {ContactProperty.phone},
      );
      if (contact == null) {
        return const ContactPickerResult.failure(ContactPickerFailure.canceled);
      }

      final phone = PhoneNumberNormalizer.extractDigits(contact);
      if (phone == null) {
        return const ContactPickerResult.failure(
          ContactPickerFailure.noPhoneNumber,
        );
      }

      return ContactPickerResult.success(
        PickedContactData(
          name: PhoneNumberNormalizer.normalizeDisplayName(contact),
          phone: phone,
        ),
      );
    } on PlatformException catch (error) {
      return ContactPickerResult.failure(
        ContactPermissionHelper.failureFromPlatform(error),
      );
    } catch (_) {
      return const ContactPickerResult.failure(ContactPickerFailure.unknown);
    }
  }
}
