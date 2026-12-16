import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/currency/currency_cubit.dart';
import '../../cubits/language/language_cubit.dart';
import 'currency_bottom_sheet.dart';
import 'currency_status_chip.dart';
import 'custom_theme_mode_switcher.dart';
import 'language_dialog.dart';
import 'language_status_chip.dart';
import 'settings_card_section.dart';
import 'settings_divider.dart';
import 'settings_tile.dart';
import 'text_header_settings.dart';

/// Settings card for app-wide language, default currency, and theme preferences.
class SettingsAppSection extends StatelessWidget {
  const SettingsAppSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextHeaderSettings(l10n.settingsAppSection),
        SettingsCardSection(
          children: [
            SettingsTile(
              title: l10n.language,
              subtitle: l10n.languageSubtitle,
              leadingIcon: Icons.language_rounded,
              accentColor: const Color(0xFF2563EB),
              onTap:
                  () => showModalBottomSheet<void>(
                    context: context,
                    builder: (_) => const LanguageDialog(),
                  ),
              trailingWidget: LanguageStatusChip(
                language: context.watch<LanguageCubit>().currentLanguage,
              ),
            ),
            const SettingsDivider(),
            SettingsTile(
              title: isArabic ? 'العملة الافتراضية' : 'Default currency',
              subtitle:
                  isArabic
                      ? 'تغيير رمز العملة المعروض بجانب المبالغ'
                      : 'Change the currency shown beside amounts',
              leadingIcon: Icons.payments_outlined,
              accentColor: const Color(0xFF0891B2),
              onTap: () => showCurrencyBottomSheet(context),
              trailingWidget: CurrencyStatusChip(
                currency: context.watch<CurrencyCubit>().state,
              ),
            ),
            const SettingsDivider(),
            SettingsTile(
              title: l10n.appearance,
              subtitle: isDark ? l10n.darkModeEnabled : l10n.lightModeEnabled,
              leadingIcon: Icons.brightness_6_rounded,
              accentColor: AppColors.accentGold,
              trailingWidget: const CustomThemeModeSwitcher(),
            ),
          ],
        ),
      ],
    );
  }
}
