import 'package:debt_managment_app/core/functions/open_whatsapp.dart';
import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';

import 'widgets/help_hero_card.dart';
import 'widgets/help_section_card.dart';
import 'widgets/help_step_item.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});
  static const String routename = '/help';

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.help)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          const HelpHeroCard(),
          const SizedBox(height: 16),
          HelpSectionCard(
            title: l10n.helpHowToUse,
            children: [
              HelpStepItem(
                number: '1',
                title: l10n.helpStepAddClientTitle,
                description: l10n.helpStepAddClientDescription,
              ),
              HelpStepItem(
                number: '2',
                title: l10n.helpStepAddDebtPaymentTitle,
                description: l10n.helpStepAddDebtPaymentDescription,
              ),
              HelpStepItem(
                number: '3',
                title: l10n.helpStepReviewStatementTitle,
                description: l10n.helpStepReviewStatementDescription,
              ),
            ],
          ),
          const SizedBox(height: 14),
          HelpSectionCard(
            title: l10n.technicalSupport,
            children: [
              Text(
                l10n.technicalSupportDescription,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isDark ? Colors.white70 : AppColors.textGrey,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => openWhatsApp(context, '+963988159532'),
                  icon: const Icon(Icons.chat_outlined),
                  label: Text(l10n.contactUsWhatsapp),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
