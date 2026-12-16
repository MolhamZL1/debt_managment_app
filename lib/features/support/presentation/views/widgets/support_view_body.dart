import 'package:debt_managment_app/core/utils/custom_snack_bar.dart';
import 'package:debt_managment_app/core/utils/show_err_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/support_product_entity.dart';
import '../../cubits/buy_support/buy_support_cubit.dart';
import '../../cubits/fetch_support_products/fetch_support_products_cubit.dart';
import 'support_header_card.dart';
import 'support_item_card.dart';

/// Body of the support bottom sheet handling product loading and purchase events.
class SupportViewBody extends StatelessWidget {
  const SupportViewBody({super.key, this.parentContext});

  final BuildContext? parentContext;

  @override
  Widget build(BuildContext context) {
    return BlocListener<BuySupportCubit, BuySupportState>(
      listener: _onPurchaseStateChanged,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SupportHeaderCard(),
            const SizedBox(height: 16),
            BlocBuilder<FetchSupportProductsCubit, FetchSupportProductsState>(
              builder: (context, state) => switch (state) {
                FetchSupportProductsLoading() => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                ),
                FetchSupportProductsError(:final message) => _buildError(
                  context,
                  message,
                ),
                FetchSupportProductsSuccess(:final products) =>
                  _buildProductsList(context, products),
                FetchSupportProductsInitial() => const SizedBox.shrink(),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed:
                () => context.read<FetchSupportProductsCubit>().fetchProducts(),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsList(
    BuildContext context,
    List<SupportProductEntity> products,
  ) {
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
          children: products
              .map(
                (product) => SupportItemCard(
                  product: product,
                  isLoading: isPurchasing && activeId == product.id,
                  isDisabled: isPurchasing,
                  onPressed:
                      () =>
                          context.read<BuySupportCubit>().buyProduct(product.id),
                ),
              )
              .toList(),
        );
      },
    );
  }

  void _onPurchaseStateChanged(BuildContext context, BuySupportState state) {
    final target = parentContext;
    switch (state) {
      case BuySupportError(:final message):
        showerrorDialog(
          context: context,
          title: 'تعذر إتمام الدعم',
          description: message,
        );
      case BuySupportSuccess(:final message):
        Navigator.pop(context);
        if (target != null && target.mounted) {
          customshowSnackBar(target, massege: message);
        }
      case BuySupportPending(:final message):
      case BuySupportCanceled(:final message):
        if (target != null && target.mounted) {
          customshowSnackBar(target, massege: message);
        }
      case BuySupportInitial():
      case BuySupportLoading():
        break;
    }
  }
}
