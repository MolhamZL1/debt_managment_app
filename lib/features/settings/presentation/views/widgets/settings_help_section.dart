import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/data.dart';
import '../../../../../generated/l10n.dart';
import '../../../../support/presentation/views/support_view.dart';
import '../about_us_view.dart';
import '../help_view.dart';
import 'settings_card_section.dart';
import 'settings_divider.dart';
import 'settings_tile.dart';
import 'text_header_settings.dart';

/// Settings card linking to help, about us, support sheet, and legal pages.
class SettingsHelpSection extends StatelessWidget {
  const SettingsHelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextHeaderSettings(l10n.settingsHelpSection),
        SettingsCardSection(
          children: [
            SettingsTile(
              title: l10n.help,
              subtitle: l10n.helpSubtitle,
              leadingIcon: Icons.help_outline_rounded,
              accentColor: AppColors.primary,
              onTap: () => Navigator.pushNamed(context, HelpPage.routename),
            ),
            const SettingsDivider(),
            SettingsTile(
              title: l10n.aboutUs,
              subtitle: l10n.aboutUsSubtitle,
              leadingIcon: Icons.info_outline_rounded,
              accentColor: AppColors.primary,
              onTap: () => Navigator.pushNamed(context, AboutUsPage.routename),
            ),
            const SettingsDivider(),
            SettingsTile(
              title: 'ادعم التطبيق',
              subtitle: 'دعم اختياري يساعد على استمرار تطوير التطبيق',
              leadingIcon: Icons.favorite_outline_rounded,
              accentColor: const Color(0xFFE11D48),
              onTap: () => showSupportBottomSheet(context),
            ),
            const SettingsDivider(),
            SettingsTile(
              title: l10n.privacyPolicy,
              subtitle: l10n.privacyPolicySubtitle,
              leadingIcon: Icons.privacy_tip_outlined,
              accentColor: AppColors.primary,
              onTap: () => launchUrl(Uri.parse(Data.privacyPolicyUrl)),
            ),
            const SettingsDivider(),
            SettingsTile(
              title: l10n.termsAndConditions,
              subtitle: l10n.termsAndConditionsSubtitle,
              leadingIcon: Icons.gavel_outlined,
              accentColor: AppColors.primary,
              onTap: () => launchUrl(Uri.parse(Data.termsAndConditionsUrl)),
            ),
          ],
        ),
      ],
    );
  }
}
