import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../domain/entities/onboarding_page_data.dart';

/// Single slide content displaying the feature icon, title, description, and optional child.
class OnboardingPageContent extends StatelessWidget {
  const OnboardingPageContent({
    super.key,
    required this.page,
    required this.textColor,
    required this.mutedTextColor,
    this.child,
  });

  final OnboardingPageData page;
  final Color textColor;
  final Color mutedTextColor;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconAccent = isDark ? AppColors.primaryLight : AppColors.primary;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 132,
                  height: 132,
                  decoration: BoxDecoration(
                    color: iconAccent.withOpacity(.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(page.icon, size: 58, color: iconAccent),
                ),
                const SizedBox(height: 36),
                Text(
                  page.title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  page.description,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: mutedTextColor,
                    height: 1.7,
                  ),
                ),
                if (child != null) ...[const SizedBox(height: 24), child!],
              ],
            ),
          ),
        );
      },
    );
  }
}
