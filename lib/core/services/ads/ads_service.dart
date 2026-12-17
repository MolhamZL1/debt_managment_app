import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../../ads/ads_id.dart';
import '../engagement/engagement_tracker.dart';

/// Manages Google Mobile Ads SDK initialization and banner ad loading.
class AdsService {
  AdsService({
    EngagementTracker? engagementTracker,
    this.hideAdsForSupporters = true,
  }) : _engagementTracker = engagementTracker;

  final EngagementTracker? _engagementTracker;

  /// Toggle to control whether supporters automatically see an ad-free UI.
  final bool hideAdsForSupporters;
  bool _initialized = false;

  /// Whether the current user has supported app development via Google Play.
  bool get isSupporter => _engagementTracker?.isSupporter ?? false;

  bool get shouldHideAds => hideAdsForSupporters && isSupporter;
  ValueListenable<bool>? get supporterListenable =>
      _engagementTracker?.supporterNotifier;

  /// Initializes the Mobile Ads SDK safely once per app session.
  Future<void> init() async {
    if (_initialized || shouldHideAds) return;
    try {
      await MobileAds.instance.initialize();
      _initialized = true;
    } catch (e) {
      debugPrint('MobileAds init failed: $e');
    }
  }

  /// Creates and starts loading an anchored adaptive [BannerAd].
  Future<BannerAd?> loadAdaptiveBanner({
    required int width,
    required void Function(BannerAd ad) onLoaded,
    void Function(LoadAdError error)? onFailed,
  }) async {
    if (shouldHideAds || width <= 0 || !AdUnitIds.isBannerConfigured) {
      return null;
    }
    if (!_initialized) await init();

    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      width,
    );
    if (size == null) return null;

    final ad = BannerAd(
      adUnitId: AdUnitIds.banner,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (loadedAd) => onLoaded(loadedAd as BannerAd),
        onAdFailedToLoad: (failedAd, error) {
          failedAd.dispose();
          debugPrint('Banner failed to load: $error');
          onFailed?.call(error);
        },
      ),
    );
    await ad.load();
    return ad;
  }
}
