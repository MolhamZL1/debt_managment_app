import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../settings/presentation/cubits/currency/currency_cubit.dart';

/// Bottom sheet list allowing the user to select their default currency.
class OnboardingCurrencySheet extends StatelessWidget {
  const OnboardingCurrencySheet({super.key});

  @override
  Widget build(BuildContext context) {
    final currentCurrency = context.watch<CurrencyCubit>().state;

    return SafeArea(
      child: ListView.separated(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        itemCount: AppCurrency.values.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final currency = AppCurrency.values[index];
          return RadioListTile<AppCurrency>(
            value: currency,
            groupValue: currentCurrency,
            title: Text(currency.displayName('ar')),
            subtitle: Text('${currency.code} - ${currency.symbol}'),
            onChanged: (value) {
              if (value == null) return;
              context.read<CurrencyCubit>().setCurrency(value);
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }
}
