import 'package:flutter/material.dart';

import '../../../../../core/functions/call_number.dart';
import '../../../../../core/functions/open_whatsapp.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';

/// Call and WhatsApp pill actions for a client with a phone number.
class ClientDetailsActions extends StatelessWidget {
  const ClientDetailsActions({super.key, required this.phoneNumber});

  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final actionTextColor = isDark ? AppColors.primaryLight : AppColors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _pill(
          label: l10n.call,
          textColor: actionTextColor,
          onTap: () => callNumber(context, phoneNumber),
        ),
        const SizedBox(height: 8),
        _pill(
          label: l10n.whatsapp,
          textColor: actionTextColor,
          onTap: () => openWhatsApp(context, phoneNumber),
        ),
      ],
    );
  }

  Widget _pill({
    required String label,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.success.withAlpha(50),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(label, style: TextStyle(color: textColor)),
      ),
    );
  }
}
