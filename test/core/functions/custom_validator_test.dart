import 'package:debt_managment_app/core/functions/custom_validator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('phoneValidator and optionalPhoneValidator accept leading + and digits', () {
    expect(CustomValidator.phoneValidator('+963912345678'), isNull);
    expect(CustomValidator.phoneValidator('+963 912 345 678'), isNull);
    expect(CustomValidator.phoneValidator('0912345678'), isNull);
    expect(CustomValidator.phoneValidator('+12345'), isNotNull);
    expect(CustomValidator.phoneValidator('++963912345678'), isNotNull);
    expect(CustomValidator.phoneValidator(''), isNotNull);

    expect(CustomValidator.optionalPhoneValidator(''), isNull);
    expect(CustomValidator.optionalPhoneValidator(null), isNull);
    expect(CustomValidator.optionalPhoneValidator('+971501234567'), isNull);
    expect(CustomValidator.optionalPhoneValidator('abc'), isNotNull);
  });
}
