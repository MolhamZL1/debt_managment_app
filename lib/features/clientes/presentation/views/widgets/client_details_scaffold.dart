import 'package:debt_managment_app/features/clientes/domain/entities/client_entity.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/delete%20client/delete_client_cubit.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/fetch%20client/fetch_client_cubit.dart';
import 'package:debt_managment_app/features/clientes/presentation/views/widgets/edit_client_bottom_sheet.dart';
import 'package:debt_managment_app/features/main/presntation/views/main_view.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:debt_managment_app/core/utils/show_err_dialog.dart';
import 'client_delete_dialog.dart';
import 'client_details_app_bar.dart';
import 'client_details_body_view.dart';

/// Stateful scaffold handling edit/delete flows and result propagation.
class ClientDetailsScaffold extends StatefulWidget {
  const ClientDetailsScaffold({
    super.key,
    required this.clientId,
    required this.name,
  });

  final int clientId;
  final String name;

  @override
  State<ClientDetailsScaffold> createState() => _ClientDetailsScaffoldState();
}

class _ClientDetailsScaffoldState extends State<ClientDetailsScaffold> {
  bool _wasUpdated = false;

  Future<void> _confirmDelete(BuildContext context) async {
    if (await showClientDeleteDialog(context) && context.mounted) {
      context.read<DeleteClientCubit>().deleteClient(widget.clientId);
    }
  }

  Future<void> _editClient(BuildContext context, ClientEntity client) async {
    final updated = await editClientBottomSheet(context, clientEntity: client);
    if (updated == true && context.mounted) {
      _wasUpdated = true;
      context.read<FetchClientCubit>().fetchClient(widget.clientId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DeleteClientCubit, DeleteClientState>(
      listener: _onDeleteState,
      builder: (context, deleteState) {
        final isDeleting = deleteState is DeleteClientLoading;
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && !isDeleting) Navigator.pop(context, _wasUpdated);
          },
          child: Scaffold(
            appBar: ClientDetailsAppBar(
              title: widget.name,
              isDeleting: isDeleting,
              onEdit: (c) => _editClient(context, c),
              onDelete: () => _confirmDelete(context),
            ),
            body: ClientDetailsBodyView(
              clientId: widget.clientId,
              isDeleting: isDeleting,
              onEdit: (c) => _editClient(context, c),
            ),
          ),
        );
      },
    );
  }

  void _onDeleteState(BuildContext context, DeleteClientState state) {
    final l10n = S.of(context);
    if (state is DeleteClientError) {
      showerrorDialog(context: context, title: l10n.genericError, description: state.message);
    } else if (state is DeleteClientSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.clientDeletedSuccessfully)));
      Navigator.pushNamedAndRemoveUntil(context, MainView.routename, (_) => false);
    }
  }
}
