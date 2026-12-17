import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../../../core/functions/custom_validator.dart';
import '../../../../../generated/l10n.dart';
import '../../../../settings/presentation/views/widgets/text_header_settings.dart';

/// Phone and address input fields for editing a client's contact info.
class EditClientFormFields extends StatelessWidget {
  const EditClientFormFields({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextHeaderSettings(l10n.phoneNumber),
        FormBuilderTextField(
          name: 'phone',
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.next,
          decoration: InputDecoration(
            hintText: l10n.optional,
            prefixIcon: const Icon(Icons.phone_outlined),
          ),
          validator: CustomValidator.optionalPhoneValidator,
        ),
        const SizedBox(height: 12),
        TextHeaderSettings(l10n.address),
        FormBuilderTextField(
          name: 'address',
          maxLength: 100,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            hintText: l10n.optional,
            prefixIcon: const Icon(Icons.location_on_outlined),
          ),
        ),
      ],
    );
  }
}
