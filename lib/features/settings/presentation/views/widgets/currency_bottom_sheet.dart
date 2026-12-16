import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/currency/currency_cubit.dart';
import 'currency_option_tile.dart';

/// Opens a modal bottom sheet to choose the default display currency.
Future<void> showCurrencyBottomSheet(BuildContext context) {
  final currencyCubit = context.read<CurrencyCubit>();
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';

  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder:
        (_) => BlocProvider.value(
          value: currencyCubit,
          child: SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.sizeOf(context).height * .72,
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isArabic ? 'اختر العملة الافتراضية' : 'Choose currency',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: AppCurrency.values.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder:
                            (_, index) => CurrencyOptionTile(
                              currency: AppCurrency.values[index],
                              isArabic: isArabic,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
  );
}
