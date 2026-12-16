import 'package:in_app_review/in_app_review.dart';

class RatingService {
  static final InAppReview _inAppReview = InAppReview.instance;

  // 1. نافذة التقييم السريعة داخل التطبيق (تظهر تلقائياً بعد حدث إيجابي)
  static Future<void> showAutoReviewPrompt() async {
    if (await _inAppReview.isAvailable()) {
      await _inAppReview.requestReview();
    }
  }

  // 2. فتح صفحة التطبيق في Google Play مباشرة (مخصص لزر "قيّم التطبيق" في الإعدادات)
  static Future<void> openStorePage() async {
    await _inAppReview.openStoreListing();
  }
}
