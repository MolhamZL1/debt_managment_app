import 'package:debt_managment_app/core/services/engagement/engagement_milestone.dart';
import 'package:debt_managment_app/core/services/engagement/engagement_rules.dart';
import 'package:debt_managment_app/core/services/engagement/engagement_tracker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('EngagementRules enforces review timing, signals, and 30d cooldown', () {
    final now = DateTime(2026, 12, 20, 12);
    final twoDaysAgo = now.subtract(const Duration(days: 2));
    final fourDaysAgo = now.subtract(const Duration(days: 4));

    expect(
      EngagementRules.canPromptReview(
        hasRated: false,
        firstOpenDate: twoDaysAgo,
        actionsCount: 10,
        reportsExportedCount: 1,
        backupsCompletedCount: 1,
        lastReviewPromptDate: null,
        milestone: EngagementMilestone.reportExported,
        now: now,
      ),
      isFalse,
    );

    expect(
      EngagementRules.canPromptReview(
        hasRated: false,
        firstOpenDate: fourDaysAgo,
        actionsCount: 1,
        reportsExportedCount: 1,
        backupsCompletedCount: 0,
        lastReviewPromptDate: null,
        milestone: EngagementMilestone.reportExported,
        now: now,
      ),
      isTrue,
    );

    expect(
      EngagementRules.canPromptReview(
        hasRated: false,
        firstOpenDate: fourDaysAgo,
        actionsCount: 6,
        reportsExportedCount: 0,
        backupsCompletedCount: 0,
        lastReviewPromptDate: now.subtract(const Duration(days: 15)),
        milestone: EngagementMilestone.debtAdded,
        now: now,
      ),
      isFalse,
    );

    expect(
      EngagementRules.canPromptReview(
        hasRated: true,
        firstOpenDate: fourDaysAgo,
        actionsCount: 6,
        reportsExportedCount: 1,
        backupsCompletedCount: 1,
        lastReviewPromptDate: null,
        milestone: EngagementMilestone.backupCompleted,
        now: now,
      ),
      isFalse,
    );
  });

  test('EngagementRules enforces support rules and never prompts on review day', () {
    final now = DateTime(2026, 12, 20, 18);
    final fifteenDaysAgo = now.subtract(const Duration(days: 15));

    expect(
      EngagementRules.canPromptSupport(
        isSupporter: false,
        firstOpenDate: fifteenDaysAgo,
        actionsCount: 15,
        reportsExportedCount: 0,
        lastReviewPromptDate: DateTime(2026, 12, 20, 9),
        lastSupportPromptDate: null,
        now: now,
      ),
      isFalse,
    );

    expect(
      EngagementRules.canPromptSupport(
        isSupporter: false,
        firstOpenDate: fifteenDaysAgo,
        actionsCount: 4,
        reportsExportedCount: 3,
        lastReviewPromptDate: now.subtract(const Duration(days: 1)),
        lastSupportPromptDate: null,
        now: now,
      ),
      isTrue,
    );

    expect(
      EngagementRules.canPromptSupport(
        isSupporter: false,
        firstOpenDate: fifteenDaysAgo,
        actionsCount: 20,
        reportsExportedCount: 4,
        lastReviewPromptDate: null,
        lastSupportPromptDate: now.subtract(const Duration(days: 59)),
        now: now,
      ),
      isFalse,
    );

    expect(
      EngagementRules.canPromptSupport(
        isSupporter: true,
        firstOpenDate: fifteenDaysAgo,
        actionsCount: 20,
        reportsExportedCount: 4,
        lastReviewPromptDate: null,
        lastSupportPromptDate: null,
        now: now,
      ),
      isFalse,
    );
  });

  test('EngagementTracker persists counters, rating flag, and supporter state', () async {
    SharedPreferences.setMockInitialValues({});
    final fixedNow = DateTime(2026, 12, 20, 10);
    final tracker = EngagementTracker(clock: () => fixedNow);

    await tracker.ensureInitialized();
    expect(await tracker.getFirstOpenDate(), fixedNow);
    expect(tracker.isSupporter, isFalse);

    await tracker.recordMilestone(EngagementMilestone.debtAdded);
    await tracker.recordMilestone(EngagementMilestone.reportExported);
    expect(await tracker.getActionsCount(), 2);
    expect(await tracker.getReportsExportedCount(), 1);

    await tracker.markRated();
    expect(await tracker.hasRated(), isTrue);

    await tracker.markSupporter();
    expect(tracker.isSupporter, isTrue);
  });
}
