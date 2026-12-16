/// Failure reasons when picking a contact from the device address book.
enum ContactPickerFailure {
  permissionDenied,
  permissionPermanentlyDenied,
  canceled,
  noPhoneNumber,
  unsupported,
  unknown,
}

/// Arabic user-facing error descriptions for [ContactPickerFailure].
extension ContactPickerFailureMessage on ContactPickerFailure? {
  String get userMessage {
    return switch (this) {
      ContactPickerFailure.permissionDenied =>
        'لم يتم منح صلاحية قراءة جهات الاتصال.',
      ContactPickerFailure.permissionPermanentlyDenied =>
        'صلاحية جهات الاتصال مرفوضة. افتح إعدادات التطبيق وفعّلها ثم حاول مرة أخرى.',
      ContactPickerFailure.noPhoneNumber =>
        'جهة الاتصال المختارة لا تحتوي على رقم هاتف.',
      ContactPickerFailure.unsupported =>
        'اختيار جهات الاتصال غير مدعوم على هذا الجهاز.',
      _ => 'حدث خطأ غير متوقع أثناء قراءة جهة الاتصال.',
    };
  }
}

/// Contact fields extracted from a device contact.
class PickedContactData {
  const PickedContactData({required this.name, required this.phone});

  final String name;
  final String phone;
}

/// Result wrapper returned by [ContactPickerService.pickContact].
class ContactPickerResult {
  const ContactPickerResult._({this.contact, this.failure});

  const ContactPickerResult.success(PickedContactData contact)
    : this._(contact: contact);

  const ContactPickerResult.failure(ContactPickerFailure failure)
    : this._(failure: failure);

  final PickedContactData? contact;
  final ContactPickerFailure? failure;

  bool get isSuccess => contact != null;
}
