import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Single bullet row highlighting an app value in [AboutUsPage].
class AboutValueRow extends StatelessWidget {
  const AboutValueRow({super.key, required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.primaryLight : AppColors.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(Icons.check_circle_rounded, color: accent),
          const SizedBox(width: 8),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
