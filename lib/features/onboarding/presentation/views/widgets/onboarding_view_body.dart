import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_images.dart';
import '../../../domain/entities/onboarding_page_data.dart';
import 'onboarding_page_content.dart';
import 'onboarding_page_indicator.dart';
import 'onboarding_setup_section.dart';

/// Composes the onboarding header, swipeable pages, indicator, and primary button.
class OnboardingViewBody extends StatelessWidget {
  const OnboardingViewBody({
    super.key,
    required this.pageController,
    required this.currentIndex,
    required this.isFinishing,
    required this.hasAcceptedLegal,
    required this.onPageChanged,
    required this.onAcceptedChanged,
    required this.onSkip,
    required this.onNext,
  });

  final PageController pageController;
  final int currentIndex;
  final bool isFinishing;
  final bool hasAcceptedLegal;
  final ValueChanged<int> onPageChanged;
  final ValueChanged<bool> onAcceptedChanged;
  final VoidCallback onSkip;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : AppColors.textDark;
    final mutedTextColor = isDark ? Colors.white70 : AppColors.textGrey;
    final pages = OnboardingPageData.pages;
    final isLastPage = currentIndex == pages.length - 1;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(
                onPressed: isFinishing || isLastPage ? null : onSkip,
                child: const Text('تخطي'),
              ),
            ),
            const SizedBox(height: 8),
            Image.asset(AppImages.imagesAppIcon, width: 82, height: 82),
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: pages.length,
                onPageChanged: onPageChanged,
                itemBuilder:
                    (context, index) => OnboardingPageContent(
                      page: pages[index],
                      textColor: textColor,
                      mutedTextColor: mutedTextColor,
                      child:
                          index == pages.length - 1
                              ? OnboardingSetupSection(
                                isAccepted: hasAcceptedLegal,
                                onAcceptedChanged: onAcceptedChanged,
                              )
                              : null,
                    ),
              ),
            ),
            OnboardingPageIndicator(
              count: pages.length,
              currentIndex: currentIndex,
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    isFinishing || (isLastPage && !hasAcceptedLegal)
                        ? null
                        : onNext,
                child: Text(isLastPage ? 'ابدأ الآن' : 'التالي'),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
