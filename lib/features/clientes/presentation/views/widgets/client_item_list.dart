import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:debt_managment_app/core/utils/currency_formatter.dart';
import 'package:debt_managment_app/features/clientes/domain/entities/client_entity.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/fetch%20clients/fetch_clients_cubit.dart';
import 'package:debt_managment_app/features/clientes/presentation/views/client_detelies_view.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClientItemList extends StatelessWidget {
  final ClientEntity clientEntity;

  const ClientItemList({super.key, required this.clientEntity});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final balanceColor =
        clientEntity.isDebt()
            ? AppColors.error.withOpacity(0.14)
            : AppColors.success.withOpacity(0.16);
    final textbalanceColor =
        clientEntity.isDebt()
            ? AppColors.error
            : (isDark ? AppColors.primaryLight : AppColors.primary);
    final l10n = S.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: () async {
          final updated = await Navigator.pushNamed(
            context,
            ClientDeteliesView.routename,
            arguments: {"id": clientEntity.id, "name": clientEntity.name},
          );
          if (updated == true && context.mounted) {
            final cubit = context.read<FetchClientsCubit>();
            cubit.fetchClients(category: cubit.currentCategory);
          }
        },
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
                  style: TextStyle(
                    color:
                        Theme.of(context).brightness == Brightness.dark
                            ? null
                            : Colors.black54,
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ],
            ),
            SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16),
                Text(
                  clientEntity.address ?? l10n.unknown,
                  style: TextStyle(
                    color:
                        Theme.of(context).brightness == Brightness.dark
                            ? null
                            : Colors.black54,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4),
            Text(
              "${l10n.lastActivity}: ${clientEntity.lastTransaction ?? l10n.noActivityYet}",
              style: TextStyle(
                color:
                    Theme.of(context).brightness == Brightness.dark
                        ? null
                        : Colors.black54,
              ),
            ),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: balanceColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "~"
            "${clientEntity.getFormattedAmount()}"
            " ${selectedCurrencySymbol(context)}"
            " ${clientEntity.isDebt() ? l10n.debt : l10n.balance}",
            style: TextStyle(
              color: textbalanceColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
