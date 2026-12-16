import 'package:flutter_contacts/flutter_contacts.dart';

/// Cleans and normalizes contact names and phone numbers.
abstract class PhoneNumberNormalizer {
  static String? extractDigits(Contact contact) {
    final raw = contact.phones.firstOrNull?.number;
    final normalized = raw?.replaceAll(RegExp(r'\D'), '');
    return normalized == null || normalized.isEmpty ? null : normalized;
  }

  static String normalizeDisplayName(Contact contact) {
    final name = contact.displayName?.trim();
    return name == null || name.isEmpty ? 'عميل جديد' : name;
  }
}
