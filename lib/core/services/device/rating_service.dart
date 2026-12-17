import 'package:in_app_review/in_app_review.dart';

import '../engagement/engagement_tracker.dart';

/// Handles in-app review prompts and Play Store review redirects safely.
class RatingService {
  RatingService({InAppReview? inAppReview})
    : _inAppReview = inAppReview ?? InAppReview.instance;

  final InAppReview _inAppReview;

  /// Requests Google Play in-app review silently after a positive milestone.
  Future<bool> requestAutoReview() async {
    try {
      if (await _inAppReview.isAvailable()) {
        await _inAppReview.requestReview();
        return true;
      }
    } catch (_) {
      // Never interrupt the user flow if store review APIs fail.
    }
    return false;
  }

  /// Opens in-app review from Settings, falling back to the store listing.
  Future<void> rateFromSettings(EngagementTracker tracker) async {
    try {
      if (await _inAppReview.isAvailable()) {
        await _inAppReview.requestReview();
      } else {
        await _inAppReview.openStoreListing();
      }
      await tracker.markRated();
    } catch (_) {
      try {
        await _inAppReview.openStoreListing();
        await tracker.markRated();
      } catch (_) {}
    }
  }
}
