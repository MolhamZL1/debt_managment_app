import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'widgets/about_contact_button.dart';
import 'widgets/about_hero_card.dart';
import 'widgets/about_section_card.dart';
import 'widgets/about_value_row.dart';

class AppBrand {
  static const String email = 'molhamsa49@gmail.com';
  static const String whatsapp = '+963 988159532';
  static const String version = '1.0.0';
}

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});
  static const String routename = '/about_us';

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutUs)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          const AboutHeroCard(),
          const SizedBox(height: 16),
          AboutSectionCard(
            title: l10n.ourMission,
            icon: Icons.flag_outlined,
            child: Text(
              l10n.brandMission,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.6,
                color: isDark ? Colors.white70 : AppColors.textGrey,
              ),
            ),
          ),
          const SizedBox(height: 12),
          AboutSectionCard(
            title: l10n.whatMakesAppDifferent,
            icon: Icons.workspace_premium_outlined,
            child: Column(
              children:
                  [
                    l10n.brandValuePrivacy,
                    l10n.brandValueArabicUi,
                    l10n.brandValueOffline,
                    l10n.brandValueClearNumbers,
                  ].map((value) => AboutValueRow(value: value)).toList(),
            ),
          ),
          const SizedBox(height: 12),
          AboutSectionCard(
            title: l10n.contactUs,
            icon: Icons.contact_support_outlined,
            child: Column(
              children: [
                AboutContactButton(
                  icon: Icons.email_outlined,
                  label: AppBrand.email,
                  onTap: () => launchUrl(Uri.parse('mailto:${AppBrand.email}')),
                ),
                const SizedBox(height: 8),
                AboutContactButton(
                  icon: Icons.chat_outlined,
                  label: '${l10n.whatsapp} ${AppBrand.whatsapp}',
                  onTap:
                      () => launchUrl(
                        Uri.parse('https://wa.me/${AppBrand.whatsapp}'),
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              '${l10n.versionShort} ${AppBrand.version}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.white54 : AppColors.textGrey,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
