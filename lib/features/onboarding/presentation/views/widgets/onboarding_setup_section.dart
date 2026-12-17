import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/data.dart';
import '../../../../settings/presentation/cubits/currency/currency_cubit.dart';
import 'onboarding_currency_picker_button.dart';
import 'onboarding_legal_link.dart';

/// Currency picker and legal acceptance controls on the final onboarding slide.
class OnboardingSetupSection extends StatelessWidget {
  const OnboardingSetupSection({
    super.key,
    required this.isAccepted,
    required this.onAcceptedChanged,
  });

  final bool isAccepted;
  final ValueChanged<bool> onAcceptedChanged;

  @override
  Widget build(BuildContext context) {
    final currency = context.watch<CurrencyCubit>().state;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        OnboardingCurrencyPickerButton(currency: currency),
        const SizedBox(height: 14),
        DecoratedBox(
          decoration: BoxDecoration(
            color:
                isDark
                    ? Colors.white.withOpacity(.06)
                    : Colors.black.withOpacity(.04),
            borderRadius: BorderRadius.circular(12),
          ),
          child: CheckboxListTile(
            value: isAccepted,
            onChanged: (value) => onAcceptedChanged(value ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: const EdgeInsetsDirectional.only(start: 6, end: 10),
            title: const Wrap(
              spacing: 4,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text('أوافق على'),
                OnboardingLegalLink(
                  label: 'سياسة الخصوصية',
                  url: Data.privacyPolicyUrl,
                ),
                Text('و'),
                OnboardingLegalLink(
                  label: 'شروط الاستخدام',
                  url: Data.termsAndConditionsUrl,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
