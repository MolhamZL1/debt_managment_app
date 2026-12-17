import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../settings/presentation/cubits/currency/currency_cubit.dart';
import 'onboarding_currency_sheet.dart';

/// Button showing the active currency and opening [OnboardingCurrencySheet].
class OnboardingCurrencyPickerButton extends StatelessWidget {
  const OnboardingCurrencyPickerButton({super.key, required this.currency});

  final AppCurrency currency;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => _showCurrencySheet(context),
      icon: const Icon(Icons.payments_outlined),
      label: Text(
        'العملة الافتراضية: ${currency.displayName('ar')} (${currency.code})',
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  void _showCurrencySheet(BuildContext context) {
    final currencyCubit = context.read<CurrencyCubit>();
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder:
          (_) => BlocProvider.value(
            value: currencyCubit,
            child: const OnboardingCurrencySheet(),
          ),
    );
  }
}
