import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/support_product_entity.dart';
import '../../cubits/buy_support/buy_support_cubit.dart';
import 'support_item_card.dart';

/// Renders the available support product cards or an empty-store notice.
class SupportProductsList extends StatelessWidget {
  const SupportProductsList({super.key, required this.products});

  final List<SupportProductEntity> products;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Text(
          'لم يتم العثور على منتجات الدعم. تأكد من إعدادها في Google Play Console.',
          textAlign: TextAlign.center,
        ),
      );
    }

    return BlocBuilder<BuySupportCubit, BuySupportState>(
      builder: (context, buyState) {
        final isPurchasing =
            buyState is BuySupportLoading || buyState is BuySupportPending;
        final activeId = switch (buyState) {
          BuySupportLoading(:final productId) => productId,
          BuySupportPending(:final productId) => productId,
          _ => null,
        };
        return Column(
          mainAxisSize: MainAxisSize.min,
          children:
              products
                  .map(
                    (product) => SupportItemCard(
                      product: product,
                      isLoading: isPurchasing && activeId == product.id,
                      isDisabled: isPurchasing,
                      onPressed:
                          () => context.read<BuySupportCubit>().buyProduct(
                            product.id,
                          ),
                    ),
                  )
                  .toList(),
        );
      },
    );
  }
}
