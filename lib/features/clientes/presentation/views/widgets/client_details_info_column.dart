import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/client_entity.dart';

/// Displays phone number, address, and inline edit trigger for a client.
class ClientDetailsInfoColumn extends StatelessWidget {
  const ClientDetailsInfoColumn({
    super.key,
    required this.clientEntity,
    this.onEdit,
  });

  final ClientEntity clientEntity;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final actionTextColor = isDark ? AppColors.primaryLight : AppColors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.phone_outlined, size: 16),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                clientEntity.phoneNumber ?? l10n.unknown,
                textDirection: TextDirection.ltr,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.location_on_outlined, size: 16),
            const SizedBox(width: 6),
            Flexible(child: Text(clientEntity.address ?? l10n.unknown)),
          ],
        ),
        if (onEdit != null) ...[
          const SizedBox(height: 10),
          InkWell(
            onTap: onEdit,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.edit_outlined, size: 15, color: actionTextColor),
                  const SizedBox(width: 4),
                  Text(
                    l10n.editClientInfo,
                    style: TextStyle(
                      color: actionTextColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
