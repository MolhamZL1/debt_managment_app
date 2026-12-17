import 'package:debt_managment_app/features/clientes/domain/entities/client_entity.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/fetch%20clients/fetch_clients_cubit.dart';
import 'package:debt_managment_app/features/clientes/presentation/views/client_detelies_view.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'client_balance_badge.dart';

class ClientItemList extends StatelessWidget {
  final ClientEntity clientEntity;

  const ClientItemList({super.key, required this.clientEntity});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final mutedColor =
        Theme.of(context).brightness == Brightness.dark ? null : Colors.black54;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: () => _openDetails(context),
        contentPadding: const EdgeInsets.all(12),
        title: Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            clientEntity.name,
            style: TextTheme.of(
              context,
            ).titleMedium!.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.phone_outlined, size: 16),
                Text(
                  clientEntity.phoneNumber ?? l10n.unknown,
                  style: TextStyle(color: mutedColor),
                  textDirection: TextDirection.ltr,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16),
                Text(
                  clientEntity.address ?? l10n.unknown,
                  style: TextStyle(color: mutedColor),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '${l10n.lastActivity}: ${clientEntity.lastTransaction ?? l10n.noActivityYet}',
              style: TextStyle(color: mutedColor),
            ),
          ],
        ),
        trailing: ClientBalanceBadge(clientEntity: clientEntity),
      ),
    );
  }

  Future<void> _openDetails(BuildContext context) async {
    final updated = await Navigator.pushNamed(
      context,
      ClientDeteliesView.routename,
      arguments: {'id': clientEntity.id, 'name': clientEntity.name},
    );
    if (updated == true && context.mounted) {
      final cubit = context.read<FetchClientsCubit>();
      cubit.fetchClients(category: cubit.currentCategory);
    }
  }
}
