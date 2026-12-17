import 'package:debt_managment_app/core/utils/custom_snack_bar.dart';
import 'package:debt_managment_app/core/utils/show_err_dialog.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/buy_support/buy_support_cubit.dart';
import '../../cubits/fetch_support_products/fetch_support_products_cubit.dart';
import 'support_error_view.dart';
import 'support_header_card.dart';
import 'support_products_list.dart';

/// Body of the support bottom sheet handling product loading and purchase events.
class SupportViewBody extends StatelessWidget {
  const SupportViewBody({super.key, this.parentContext});

  final BuildContext? parentContext;

  @override
  Widget build(BuildContext context) {
    final l10n = S.maybeOf(context);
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
                FetchSupportProductsError(:final message) => SupportErrorView(
                  message: message,
                ),
                FetchSupportProductsSuccess(:final products) =>
                  SupportProductsList(products: products),
                FetchSupportProductsInitial() => const SizedBox.shrink(),
              },
            ),
            TextButton(
              onPressed: () => context.read<BuySupportCubit>().restorePurchases(),
              child: Text(l10n?.restorePurchases ?? 'استعادة المشتريات السابقة'),
            ),
          ],
        ),
      ),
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
        final msg = S.maybeOf(context)?.supportThankYou ?? message;
        Navigator.pop(context);
        if (target != null && target.mounted) {
          customshowSnackBar(target, massege: msg);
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
