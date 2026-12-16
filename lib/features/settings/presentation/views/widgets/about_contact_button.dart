import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Outlined contact action button used in [AboutUsPage].
class AboutContactButton extends StatelessWidget {
  const AboutContactButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.primaryLight : AppColors.primary;

    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 46),
        alignment: Alignment.centerRight,
        foregroundColor: accent,
        side: BorderSide(color: accent.withOpacity(.35)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
