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
class SettingsSupportSection extends StatefulWidget {
  const SettingsSupportSection({super.key});

  @override
  State<SettingsSupportSection> createState() => _SettingsSupportSectionState();
}

class _SettingsSupportSectionState extends State<SettingsSupportSection> {
  static const Color _royalGold = Color(0xFFD4AF37);
  bool _isRatingLoading = false;

  Future<void> _onRateTap() async {
    if (_isRatingLoading) return;
    setState(() => _isRatingLoading = true);
    try {
      await getIt.get<RatingService>().rateFromSettings(
        getIt.get<EngagementTracker>(),
      );
    } finally {
      if (mounted) {
        setState(() => _isRatingLoading = false);
      }
    }
  }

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
              onTap: _isRatingLoading ? null : _onRateTap,
              trailingWidget:
                  _isRatingLoading
                      ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: _royalGold,
                        ),
                      )
                      : null,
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
