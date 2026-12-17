import 'dart:io';

import 'package:flutter/foundation.dart';

import 'ads_data.dart';

/// Resolves platform-appropriate AdMob unit IDs from [AdsData].
class AdUnitIds {
  const AdUnitIds._();

  static String get banner {
    if (!kReleaseMode) {
      return Platform.isAndroid
          ? AdsData.androidTestBannerId
          : AdsData.iosTestBannerId;
    }
    return Platform.isAndroid
        ? AdsData.androidBannerId
        : AdsData.iosBannerId;
  }

  static bool get isBannerConfigured =>
      !banner.contains('XXXXXXXXXXXXXXXX');
}
