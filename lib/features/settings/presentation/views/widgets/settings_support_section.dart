import 'package:flutter/material.dart';

import '../../../../../core/services/device/rating_service.dart';
import '../../../../../core/services/di/get_it_service.dart';
import '../../../../../core/services/engagement/engagement_tracker.dart';
import '../../../../../generated/l10n.dart';
import '../../../../support/presentation/views/support_view.dart';
import 'settings_card_section.dart';
import 'settings_divider.dart';
import 'settings_tile.dart';
import 'text_header_settings.dart';

/// Settings card offering Store rating and optional Google Play support tiers.
class SettingsSupportSection extends StatelessWidget {
  const SettingsSupportSection({super.key});

  static const Color _royalGold = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextHeaderSettings(l10n.supportSectionTitle),
        SettingsCardSection(
          children: [
            SettingsTile(
              title: l10n.rateAppTitle,
              subtitle: l10n.rateAppSubtitle,
              leadingIcon: Icons.star_rounded,
              accentColor: _royalGold,
              onTap:
                  () => getIt.get<RatingService>().rateFromSettings(
                    getIt.get<EngagementTracker>(),
                  ),
            ),
            const SettingsDivider(),
            SettingsTile(
              title: l10n.supportDevTitle,
              subtitle: l10n.supportDevSubtitle,
              leadingIcon: Icons.coffee_rounded,
              accentColor: _royalGold,
              onTap: () => showSupportBottomSheet(context),
            ),
          ],
        ),
      ],
    );
  }
}
