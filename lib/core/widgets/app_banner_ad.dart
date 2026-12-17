import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../services/ads/ads_service.dart';
import '../services/di/get_it_service.dart';

/// Displays an anchored adaptive banner ad unless hidden for supporters.
class AppBannerAd extends StatefulWidget {
  const AppBannerAd({super.key, this.adsService});

  final AdsService? adsService;

  @override
  State<AppBannerAd> createState() => _AppBannerAdState();
}

class _AppBannerAdState extends State<AppBannerAd> {
  static const int _maxRetries = 2;
  BannerAd? _bannerAd;
  Timer? _retryTimer;
  bool _isLoaded = false;
  bool _startedLoading = false;
  int _retryCount = 0;

  AdsService get _adsService => widget.adsService ?? getIt.get<AdsService>();

  @override
  void initState() {
    super.initState();
    _adsService.supporterListenable?.addListener(_onSupporterChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_startedLoading || _adsService.shouldHideAds) return;
    _startedLoading = true;
    _loadAd();
  }

  void _onSupporterChanged() {
    if (!mounted || !_adsService.shouldHideAds) return;
    _retryTimer?.cancel();
    _bannerAd?.dispose();
    setState(() { _bannerAd = null; _isLoaded = false; });
  }

  Future<void> _loadAd() async {
    if (_adsService.shouldHideAds) return;
    await _adsService.loadAdaptiveBanner(
      width: MediaQuery.sizeOf(context).width.truncate(),
      onLoaded: (ad) {
        if (!mounted || _adsService.shouldHideAds) {
          ad.dispose();
          return;
        }
        setState(() { _bannerAd?.dispose(); _bannerAd = ad; _isLoaded = true; _retryCount = 0; });
      },
      onFailed: (_) => _scheduleRetry(),
    );
  }

  void _scheduleRetry() {
    if (!mounted || _adsService.shouldHideAds || _retryCount >= _maxRetries) return;
    _retryCount++;
    _retryTimer?.cancel();
    _retryTimer = Timer(Duration(seconds: 10 * _retryCount), () {
      if (mounted && !_isLoaded) _loadAd();
    });
  }

  @override
  void dispose() {
    _adsService.supporterListenable?.removeListener(_onSupporterChanged);
    _retryTimer?.cancel();
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_adsService.shouldHideAds || !_isLoaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }
    return SizedBox(
      width: _bannerAd!.size.width.toDouble(),
      height: _bannerAd!.size.height.toDouble(),
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
