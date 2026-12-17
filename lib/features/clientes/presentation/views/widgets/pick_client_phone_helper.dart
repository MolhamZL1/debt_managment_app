import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../../../core/services/device/contact_picker_service.dart';
import '../../../../../core/utils/show_err_dialog.dart';

/// Prompts the user to pick a phone contact and patches the `'phone'` field.
Future<void> pickClientPhoneIntoForm(
  BuildContext context,
  GlobalKey<FormBuilderState> formKey,
) async {
  final result = await const ContactPickerService().pickContact();
  if (!context.mounted || result.failure == ContactPickerFailure.canceled) {
    return;
  }
  if (result.contact != null) {
    formKey.currentState?.patchValue({'phone': result.contact!.phone});
    return;
  }
  showerrorDialog(
    context: context,
    title: 'تعذر اختيار جهة الاتصال',
    description: result.failure.userMessage,
  );
}
