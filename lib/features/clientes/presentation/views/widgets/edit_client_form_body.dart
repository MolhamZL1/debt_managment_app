import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../../../generated/l10n.dart';
import '../../../domain/entities/client_entity.dart';
import '../../cubits/update client/update_client_cubit.dart';
import 'edit_client_form_actions.dart';
import 'edit_client_form_fields.dart';
import 'pick_client_phone_helper.dart';

/// Form body inside [editClientBottomSheet] for updating phone & address.
class EditClientFormBody extends StatelessWidget {
  const EditClientFormBody({
    super.key,
    required this.formKey,
    required this.clientEntity,
    required this.isLoading,
  });

  final GlobalKey<FormBuilderState> formKey;
  final ClientEntity clientEntity;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return PopScope(
      canPop: !isLoading,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: AbsorbPointer(
          absorbing: isLoading,
          child: FormBuilder(
            key: formKey,
            initialValue: {
              'phone': clientEntity.phoneNumber ?? '',
              'address': clientEntity.address ?? '',
            },
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.editClientInfo,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    clientEntity.name,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed:
                        isLoading
                            ? null
                            : () => pickClientPhoneIntoForm(context, formKey),
                    icon: const Icon(Icons.contacts_outlined),
                    label: const Text('اختيار الرقم من جهات الاتصال'),
                  ),
                  const SizedBox(height: 20),
                  const EditClientFormFields(),
                  const SizedBox(height: 16),
                  EditClientFormActions(
                    isLoading: isLoading,
                    onCancel: () => Navigator.pop(context),
                    onSave: () => _submit(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _submit(BuildContext context) {
    if (!(formKey.currentState?.saveAndValidate() ?? false)) return;
    final data = formKey.currentState!.value;
    context.read<UpdateClientCubit>().updateClient(
      clientId: clientEntity.id,
      phone: data['phone'] as String?,
      address: data['address'] as String?,
    );
  }
}
