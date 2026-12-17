import 'engagement_milestone.dart';

/// Pure eligibility rules for smart review and developer-support prompts.
class EngagementRules {
  const EngagementRules._();

  static const int minDaysForReview = 3;
  static const int minActionsForReview = 5;
  static const int reviewCooldownDays = 30;

  static const int minDaysForSupport = 14;
  static const int minActionsForSupport = 15;
  static const int minReportsForSupport = 3;
  static const int supportCooldownDays = 60;

  static bool canPromptReview({
    required bool hasRated,
    required DateTime? firstOpenDate,
    required int actionsCount,
    required int reportsExportedCount,
    required int backupsCompletedCount,
    required DateTime? lastReviewPromptDate,
    required EngagementMilestone milestone,
    required DateTime now,
  }) {
    if (hasRated || firstOpenDate == null) return false;
    if (now.difference(firstOpenDate).inDays < minDaysForReview) return false;

    final hasSignal =
        actionsCount >= minActionsForReview ||
        reportsExportedCount >= 1 ||
        backupsCompletedCount >= 1 ||
        milestone == EngagementMilestone.reportExported ||
        milestone == EngagementMilestone.backupCompleted;
    if (!hasSignal) return false;

    if (lastReviewPromptDate == null) return true;
    return now.difference(lastReviewPromptDate).inDays >= reviewCooldownDays;
  }

  static bool canPromptSupport({
    required bool isSupporter,
    required DateTime? firstOpenDate,
    required int actionsCount,
    required int reportsExportedCount,
    required DateTime? lastReviewPromptDate,
    required DateTime? lastSupportPromptDate,
    required DateTime now,
  }) {
    if (isSupporter || firstOpenDate == null) return false;
    if (now.difference(firstOpenDate).inDays < minDaysForSupport) return false;

    final hasSignal =
        actionsCount >= minActionsForSupport ||
        reportsExportedCount >= minReportsForSupport;
    if (!hasSignal) return false;

    if (lastReviewPromptDate != null && isSameDay(lastReviewPromptDate, now)) {
      return false;
    }
    if (lastSupportPromptDate == null) return true;
    return now.difference(lastSupportPromptDate).inDays >= supportCooldownDays;
  }

  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
