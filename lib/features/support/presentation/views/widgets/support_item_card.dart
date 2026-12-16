import 'package:flutter/material.dart';

import 'package:debt_managment_app/core/theme/app_colors.dart';
import '../../../domain/entities/support_product_entity.dart';

/// Card representing a single consumable support tier.
class SupportItemCard extends StatelessWidget {
  const SupportItemCard({
    super.key,
    required this.product,
    required this.isLoading,
    required this.isDisabled,
    required this.onPressed,
  });

  final SupportProductEntity product;
  final bool isLoading;
  final bool isDisabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accentColor = isDark ? AppColors.primaryLight : AppColors.primary;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Text(_emoji(product.id), style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _title(product),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.price,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            FilledButton(
              onPressed: isDisabled ? null : onPressed,
              child:
                  isLoading
                      ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                      : const Text('دعم'),
            ),
          ],
        ),
      ),
    );
  }

  String _emoji(String productId) {
    return switch (productId) {
      'support_coffee' => '☕',
      'support_small' => '❤️',
      'support_big' => '🌟',
      _ => '💛',
    };
  }

  String _title(SupportProductEntity product) {
    return switch (product.id) {
      'support_coffee' => 'ادعمني بقهوة',
      'support_small' => 'دعم بسيط',
      'support_big' => 'دعم كبير',
      _ => product.title.isNotEmpty ? product.title : 'ادعم التطبيق',
    };
  }
}
