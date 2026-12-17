import 'package:debt_managment_app/core/services/storage/local_storage_service.dart';
import 'package:debt_managment_app/features/main/presntation/views/main_view.dart';
import 'package:debt_managment_app/features/settings/presentation/cubits/currency/currency_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/onboarding_page_data.dart';
import 'widgets/onboarding_view_body.dart';

/// First-launch onboarding flow collecting default currency and legal consent.
class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  static const routename = '/onboarding';

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  bool _isFinishing = false;
  bool _hasAcceptedLegal = false;

  bool get _isLastPage =>
      _currentIndex == OnboardingPageData.pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_isFinishing) return;
    if (!_hasAcceptedLegal) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يجب الموافقة على سياسة الخصوصية وشروط الاستخدام.'),
        ),
      );
      return;
    }

    setState(() => _isFinishing = true);
    await context.read<CurrencyCubit>().setCurrency(
      context.read<CurrencyCubit>().state,
    );
    await LocalStorageService.markLegalAccepted();
    await LocalStorageService.markOnboardingSeen();

    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(
      context,
      MainView.routename,
      (route) => false,
    );
  }

  void _next() {
    if (_isLastPage) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  void _skip() {
    _pageController.animateToPage(
      OnboardingPageData.pages.length - 1,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: OnboardingViewBody(
        pageController: _pageController,
        currentIndex: _currentIndex,
        isFinishing: _isFinishing,
        hasAcceptedLegal: _hasAcceptedLegal,
        onPageChanged: (index) => setState(() => _currentIndex = index),
        onAcceptedChanged: (val) => setState(() => _hasAcceptedLegal = val),
        onSkip: _skip,
        onNext: _next,
      ),
    );
  }
}
