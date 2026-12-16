import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../cubits/currency/currency_cubit.dart';

/// Selectable row representing one [AppCurrency] inside the currency sheet.
class CurrencyOptionTile extends StatelessWidget {
  const CurrencyOptionTile({
    super.key,
    required this.currency,
    required this.isArabic,
  });

  final AppCurrency currency;
  final bool isArabic;

  @override
  Widget build(BuildContext context) {
    final currentCurrency = context.watch<CurrencyCubit>().state;

    return InkWell(
      onTap: () {
        context.read<CurrencyCubit>().setCurrency(currency);
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Radio<AppCurrency>(
              value: currency,
              groupValue: currentCurrency,
              onChanged: (value) {
                if (value == null) return;
                context.read<CurrencyCubit>().setCurrency(value);
                Navigator.pop(context);
              },
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currency.displayName(isArabic ? 'ar' : 'en'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${currency.code} · ${currency.symbol}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color:
                          Theme.of(context).brightness == Brightness.dark
                              ? Colors.white60
                              : AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
