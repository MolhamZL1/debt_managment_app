import 'package:debt_managment_app/core/services/get_it_service.dart';
import 'package:debt_managment_app/core/services/support_purchase_service.dart';
import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:debt_managment_app/core/utils/custom_snack_bar.dart';
import 'package:debt_managment_app/core/utils/show_err_dialog.dart';
import 'package:debt_managment_app/features/settings/presentation/cubits/support_purchase/support_purchase_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SupportAppBottomSheet extends StatelessWidget {
  const SupportAppBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) =>
              SupportPurchaseCubit(getIt.get<SupportPurchaseService>())
                ..loadProducts(),
      child: BlocConsumer<SupportPurchaseCubit, SupportPurchaseState>(
        listenWhen: (previous, current) {
          return previous.message != current.message ||
              previous.errorMessage != current.errorMessage;
        },
        listener: (context, state) {
          final errorMessage = state.errorMessage;
          if (errorMessage != null) {
            showerrorDialog(
              context: context,
              title: 'تعذر إتمام الدعم',
              description: errorMessage,
            );
            return;
          }

          final message = state.message;
          if (message != null) {
            customshowSnackBar(context, massege: message);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'ادعم التطبيق',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'الدعم اختياري بالكامل ولا يفتح ميزات مدفوعة.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color:
                          Theme.of(context).brightness == Brightness.dark
                              ? Colors.white70
                              : AppColors.textGrey,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (state.isLoading)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(24),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (!state.isStoreAvailable)
                    const _SupportInfoMessage(
                      message: 'خدمة الشراء غير متاحة حالياً.',
                    )
                  else if (state.products.isEmpty)
                    const _SupportInfoMessage(
                      message:
                          'لم يتم العثور على منتجات الدعم. تأكد من إعدادها في Google Play Console.',
                    )
                  else
                    ..._orderedProducts(state.products).map(
                      (product) => _SupportProductTile(
                        product: product,
                        isPurchasing:
                            state.isPurchasing &&
                            state.selectedProductId == product.id,
                        isDisabled: state.isPurchasing,
                        onTap:
                            () => context.read<SupportPurchaseCubit>().buy(
                              product,
                            ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static List<ProductDetails> _orderedProducts(List<ProductDetails> products) {
    final values = products.toList();
    values.sort((a, b) => _productOrder(a.id).compareTo(_productOrder(b.id)));
    return values;
  }

  static int _productOrder(String productId) {
    return switch (productId) {
      'support_coffee' => 0,
      'support_small' => 1,
      'support_big' => 2,
      _ => 99,
    };
  }
}

class _SupportProductTile extends StatelessWidget {
  const _SupportProductTile({
    required this.product,
    required this.isPurchasing,
    required this.isDisabled,
    required this.onTap,
  });

  final ProductDetails product;
  final bool isPurchasing;
  final bool isDisabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color:
            isDark
                ? Colors.white.withOpacity(.06)
                : AppColors.primary.withOpacity(.06),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: isDisabled ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Text(
                  _supportEmoji(product.id),
                  style: const TextStyle(fontSize: 26),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _supportTitle(product.id),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        product.price,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isPurchasing)
                  const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  const Icon(Icons.chevron_left_rounded),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _supportEmoji(String productId) {
    return switch (productId) {
      'support_coffee' => '☕',
      'support_small' => '❤️',
      'support_big' => '🌟',
      _ => '💛',
    };
  }

  String _supportTitle(String productId) {
    return switch (productId) {
      'support_coffee' => 'ادعمني بقهوة',
      'support_small' => 'دعم بسيط',
      'support_big' => 'دعم كبير',
      _ => 'ادعم التطبيق',
    };
  }
}

class _SupportInfoMessage extends StatelessWidget {
  const _SupportInfoMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
