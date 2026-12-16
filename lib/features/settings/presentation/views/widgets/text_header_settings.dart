import 'package:debt_managment_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TextHeaderSettings extends StatelessWidget {
  const TextHeaderSettings(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, end: 4, bottom: 10),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: isDark ? AppColors.primaryLight : AppColors.primary,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}
