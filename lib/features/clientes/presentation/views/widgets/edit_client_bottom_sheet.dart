import 'package:debt_managment_app/core/functions/custom_validator.dart';
import 'package:debt_managment_app/core/services/device/contact_picker_service.dart';
import 'package:debt_managment_app/core/services/di/get_it_service.dart';
import 'package:debt_managment_app/core/utils/custom_snack_bar.dart';
import 'package:debt_managment_app/core/utils/show_err_dialog.dart';
import 'package:debt_managment_app/features/clientes/domain/entities/client_entity.dart';
import 'package:debt_managment_app/features/clientes/domain/repo/clientes_repo.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/update%20client/update_client_cubit.dart';
import 'package:debt_managment_app/features/settings/presentation/views/widgets/text_header_settings.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:loading_indicator/loading_indicator.dart';

/// Opens a bottom sheet to edit [clientEntity]'s phone number and address.
///
/// Returns `true` when the client record is updated successfully.
Future<bool?> editClientBottomSheet(
  BuildContext parentContext, {
  required ClientEntity clientEntity,
}) {
  final formKey = GlobalKey<FormBuilderState>();
  const contactPickerService = ContactPickerService();

  return showModalBottomSheet<bool>(
    context: parentContext,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: false,
    enableDrag: false,
    builder: (sheetContext) {
      final bottomInset = MediaQuery.of(sheetContext).viewInsets.bottom;
      final l10n = S.of(sheetContext);
      return BlocProvider(
        create: (_) => UpdateClientCubit(getIt.get<ClientesRepo>()),
        child: BlocConsumer<UpdateClientCubit, UpdateClientState>(
          listener: (blocContext, state) {
            if (state is UpdateClientSuccess) {
              Navigator.pop(sheetContext, true);
              customshowSnackBar(
                parentContext,
                massege: l10n.clientUpdatedSuccessfully,
              );
            }

            if (state is UpdateClientError) {
              Navigator.pop(sheetContext, false);
              showerrorDialog(
                context: parentContext,
                title: l10n.updateClientFailed,
                description: state.message,
              );
            }
          },
          builder: (blocContext, state) {
            final isLoading = state is UpdateClientLoading;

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
                            textAlign: TextAlign.start,
                            style:
                                Theme.of(sheetContext).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            clientEntity.name,
                            style: Theme.of(sheetContext).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            onPressed:
                                isLoading
                                    ? null
                                    : () => _pickPhoneFromContacts(
                                      context: sheetContext,
                                      formKey: formKey,
                                      contactPickerService:
                                          contactPickerService,
                                    ),
                            icon: const Icon(Icons.contacts_outlined),
                            label: const Text('اختيار الرقم من جهات الاتصال'),
                          ),
                          const SizedBox(height: 20),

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
                              prefixIcon: const Icon(
                                Icons.location_on_outlined,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: TextButton(
                                  onPressed:
                                      isLoading
                                          ? null
                                          : () => Navigator.pop(sheetContext),
                                  child: Text(l10n.cancel),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed:
                                      isLoading
                                          ? null
                                          : () {
                                            if (formKey.currentState
                                                    ?.saveAndValidate() ??
                                                false) {
                                              final data =
                                                  formKey.currentState!.value;
                                              blocContext
                                                  .read<UpdateClientCubit>()
                                                  .updateClient(
                                                    clientId: clientEntity.id,
                                                    phone:
                                                        data['phone']
                                                            as String?,
                                                    address:
                                                        data['address']
                                                            as String?,
                                                  );
                                            }
                                          },
                                  child:
                                      isLoading
                                          ? const SizedBox(
                                            width: 25,
                                            height: 25,
                                            child: LoadingIndicator(
                                              indicatorType:
                                                  Indicator.ballPulse,
                                              colors: [Colors.white],
                                              strokeWidth: 2,
                                            ),
                                          )
                                          : Text(l10n.save),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      );
    },
  );
}

Future<void> _pickPhoneFromContacts({
  required BuildContext context,
  required GlobalKey<FormBuilderState> formKey,
  required ContactPickerService contactPickerService,
}) async {
  final result = await contactPickerService.pickContact();

  if (!context.mounted || result.failure == ContactPickerFailure.canceled) {
    return;
  }

  final contact = result.contact;
  if (contact != null) {
    formKey.currentState?.patchValue({'phone': contact.phone});
    return;
  }

  showerrorDialog(
    context: context,
    title: 'تعذر اختيار جهة الاتصال',
    description: result.failure.userMessage,
  );
}
