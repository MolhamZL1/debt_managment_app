import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';

/// Animated dot indicator row for onboarding pages.
class OnboardingPageIndicator extends StatelessWidget {
  const OnboardingPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  final int count;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = isDark ? AppColors.primaryLight : AppColors.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: index == currentIndex ? 28 : 8,
          height: 8,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color:
                index == currentIndex
                    ? activeColor
                    : AppColors.textGrey.withOpacity(.28),
            borderRadius: BorderRadius.circular(100),
          ),
        ),
      ),
    );
  }
}
