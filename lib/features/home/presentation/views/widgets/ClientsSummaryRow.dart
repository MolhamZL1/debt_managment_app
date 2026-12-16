import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import 'ClientSummaryItem.dart';

class ClientsSummaryRow extends StatelessWidget {
  final int totalClients;
  final int indebtedCount;
  final int nonIndebtedCount;

  const ClientsSummaryRow({
    super.key,
    required this.totalClients,
    required this.indebtedCount,
    required this.nonIndebtedCount,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return Row(
      children: [
        Expanded(
          child: ClientSummaryItem(
            title: l10n.indebtedClients,
            value: indebtedCount,
            icon: Icons.trending_up_rounded,
            color: AppColors.error,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClientSummaryItem(
            title: l10n.nonIndebtedClients,
            value: nonIndebtedCount,
            icon: Icons.check_circle_rounded,
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClientSummaryItem(
            title: l10n.total,
            value: totalClients,
            icon: Icons.group_rounded,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}
