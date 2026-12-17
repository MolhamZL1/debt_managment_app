import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

import '../../../../../core/services/di/get_it_service.dart';
import '../../../../../core/utils/custom_snack_bar.dart';
import '../../../../../core/utils/show_err_dialog.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/client_entity.dart';
import '../../../domain/repo/clientes_repo.dart';
import '../../cubits/update client/update_client_cubit.dart';
import 'edit_client_form_body.dart';

/// Opens a bottom sheet to edit [clientEntity]'s phone number and address.
Future<bool?> editClientBottomSheet(
  BuildContext parentContext, {
  required ClientEntity clientEntity,
}) {
  final formKey = GlobalKey<FormBuilderState>();

  return showModalBottomSheet<bool>(
    context: parentContext,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: false,
    enableDrag: false,
    builder: (sheetContext) {
      final l10n = S.of(sheetContext);
      return BlocProvider(
        create: (_) => UpdateClientCubit(getIt.get<ClientesRepo>()),
        child: BlocConsumer<UpdateClientCubit, UpdateClientState>(
          listener: (_, state) {
            if (state is UpdateClientSuccess) {
              Navigator.pop(sheetContext, true);
              customshowSnackBar(
                parentContext,
                massege: l10n.clientUpdatedSuccessfully,
              );
            } else if (state is UpdateClientError) {
              Navigator.pop(sheetContext, false);
              showerrorDialog(
                context: parentContext,
                title: l10n.updateClientFailed,
                description: state.message,
              );
            }
          },
          builder:
              (_, state) => EditClientFormBody(
                formKey: formKey,
                clientEntity: clientEntity,
                isLoading: state is UpdateClientLoading,
              ),
        ),
      );
    },
  );
}
