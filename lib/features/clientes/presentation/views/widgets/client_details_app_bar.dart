import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../../reports/presentation/views/widgets/export_report_bottom_sheet.dart';
import '../../../domain/entities/client_entity.dart';
import '../../cubits/fetch client/fetch_client_cubit.dart';

/// AppBar for [ClientDeteliesView] providing export, edit, and delete actions.
class ClientDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ClientDetailsAppBar({
    super.key,
    required this.title,
    required this.isDeleting,
    required this.onEdit,
    required this.onDelete,
  });

  final String title;
  final bool isDeleting;
  final ValueChanged<ClientEntity> onEdit;
  final VoidCallback onDelete;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return AppBar(
      title: Text(title),
      centerTitle: false,
      actions: [
        BlocBuilder<FetchClientCubit, FetchClientState>(
          builder: (context, fetchState) {
            final client =
                fetchState is FetchClientSuccess
                    ? fetchState.clientEntity
                    : null;
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: l10n.exportStatement,
                  onPressed:
                      isDeleting || client == null
                          ? null
                          : () => showExportReportBottomSheet(
                            context,
                            clientId: client.id,
                            clientName: client.name,
                            clientPhone: client.phoneNumber,
                          ),
                  icon: const Icon(Icons.file_download_outlined),
                ),
                IconButton(
                  tooltip: l10n.editClientInfo,
                  onPressed:
                      isDeleting || client == null
                          ? null
                          : () => onEdit(client),
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            );
          },
        ),
        IconButton(
          tooltip: l10n.delete,
          onPressed: isDeleting ? null : onDelete,
          icon:
              isDeleting
                  ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                  : const Icon(Icons.delete_outlined),
        ),
      ],
    );
  }
}
