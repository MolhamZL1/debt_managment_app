import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:debt_managment_app/core/utils/currency_formatter.dart';
import 'package:debt_managment_app/features/transactions/domain/entities/transaction_entity.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';

import '../../../../clientes/presentation/views/client_detelies_view.dart';

class TransactionItemCard extends StatelessWidget {
  const TransactionItemCard({super.key, required this.transactionEntity});
  final TransactionEntity transactionEntity;

  @override
  Widget build(BuildContext context) {
    return transactionEntity.isDebt
        ? TransactionDebtItem(tx: transactionEntity)
        : TransactionPaymentItem(tx: transactionEntity);
  }
}

class TransactionDebtItem extends StatelessWidget {
  const TransactionDebtItem({super.key, required this.tx});

  final TransactionEntity tx;

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFFFEBEE);
    const fg = Color(0xFFC62828);
    final l10n = S.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: () {
          Navigator.pushNamed(
            context,
            ClientDeteliesView.routename,
            arguments: {"id": tx.clientId, "name": tx.clientName},
          );
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: const CircleAvatar(
          backgroundColor: bg,
          child: Icon(Icons.arrow_upward, color: fg),
        ),
        title: Text(
          tx.clientName,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tx.date,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 2),
            Text(tx.description ?? "", style: const TextStyle(fontSize: 12)),
          ],
        ),
        trailing: Chip(
          backgroundColor: bg,
          label: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              "~"
              '${tx.getFormattedAmount()}'
              " ${selectedCurrencySymbol(context)}"
              " "
              "${l10n.debt}",
              style: TextStyle(
                color: fg,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class TransactionPaymentItem extends StatelessWidget {
  const TransactionPaymentItem({super.key, required this.tx});

  final TransactionEntity tx;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = AppColors.success.withOpacity(0.14);
    final fg = isDark ? AppColors.primaryLight : AppColors.primary;
    final l10n = S.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: () {
          Navigator.pushNamed(
            context,
            ClientDeteliesView.routename,
            arguments: {"id": tx.clientId, "name": tx.clientName},
          );
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: bg,
          child: Icon(Icons.arrow_downward, color: fg),
        ),
        title: Text(
          tx.clientName,
          style: Theme.of(
            context,
          ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              tx.date,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 2),
            Text(tx.description ?? "", style: const TextStyle(fontSize: 12)),
          ],
        ),
        trailing: Chip(
          backgroundColor: bg,
          label: Text(
            "~"
            '${tx.getFormattedAmount()}'
            " ${selectedCurrencySymbol(context)}"
            " "
            "${l10n.pay}",
            style: TextStyle(
              color: fg,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
