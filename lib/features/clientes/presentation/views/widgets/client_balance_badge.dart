import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/currency_formatter.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/client_entity.dart';

/// Compact pill displaying a client's debt or credit balance.
class ClientBalanceBadge extends StatelessWidget {
  const ClientBalanceBadge({super.key, required this.clientEntity});

  final ClientEntity clientEntity;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = S.of(context);
    final isDebt = clientEntity.isDebt();
    final bgColor =
        isDebt
            ? AppColors.error.withOpacity(0.14)
            : AppColors.success.withOpacity(0.16);
    final textColor =
        isDebt
            ? AppColors.error
            : (isDark ? AppColors.primaryLight : AppColors.primary);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '~${clientEntity.getFormattedAmount()}'
        ' ${selectedCurrencySymbol(context)}'
        ' ${isDebt ? l10n.debt : l10n.balance}',
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
