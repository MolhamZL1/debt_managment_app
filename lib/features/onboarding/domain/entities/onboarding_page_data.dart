import 'package:flutter/material.dart';

/// Immutable slide model for the onboarding walkthrough.
class OnboardingPageData {
  const OnboardingPageData({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  static const List<OnboardingPageData> pages = [
    OnboardingPageData(
      icon: Icons.account_balance_wallet_outlined,
      title: 'تابع الديون بوضوح',
      description: 'سجل ديون العملاء ودفعاتهم واعرف الرصيد الحالي لكل عميل.',
    ),
    OnboardingPageData(
      icon: Icons.people_alt_outlined,
      title: 'كل العملاء في مكان واحد',
      description: 'ابحث عن العملاء، راجع تفاصيلهم، وافتح كشف الحساب بسرعة.',
    ),
    OnboardingPageData(
      icon: Icons.cloud_off_outlined,
      title: 'يعمل بدون إنترنت',
      description: 'بياناتك محفوظة محليًا على الجهاز ولا تحتاج إلى تسجيل دخول.',
    ),
    OnboardingPageData(
      icon: Icons.tune_rounded,
      title: 'إعدادات البداية',
      description:
          'اختر العملة الافتراضية ووافق على سياسة الخصوصية وشروط الاستخدام.',
    ),
  ];
}
