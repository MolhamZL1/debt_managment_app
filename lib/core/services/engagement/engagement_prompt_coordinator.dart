import 'package:flutter/material.dart';

import '../../widgets/support_prompt_bottom_sheet.dart';
import '../device/rating_service.dart';
import 'engagement_milestone.dart';
import 'engagement_rules.dart';
import 'engagement_tracker.dart';

/// Records user milestones and triggers review or support prompts cleanly.
class EngagementPromptCoordinator {
  EngagementPromptCoordinator({
    required EngagementTracker tracker,
    required RatingService ratingService,
  }) : _tracker = tracker,
       _ratingService = ratingService;

  final EngagementTracker _tracker;
  final RatingService _ratingService;
  bool _isChecking = false;

  /// Increments counters for [milestone] and evaluates prompt eligibility.
  Future<void> onMilestoneCompleted(
    BuildContext context,
    EngagementMilestone milestone,
  ) async {
    if (_isChecking) return;
    _isChecking = true;
    try {
      await _tracker.recordMilestone(milestone);
      final now = _tracker.now();
      final firstOpen = await _tracker.getFirstOpenDate();
      final actions = await _tracker.getActionsCount();
      final reports = await _tracker.getReportsExportedCount();
      final backups = await _tracker.getBackupsCompletedCount();
      final lastReview = await _tracker.getLastReviewPromptDate();

      if (EngagementRules.canPromptReview(
        hasRated: await _tracker.hasRated(),
        firstOpenDate: firstOpen,
        actionsCount: actions,
        reportsExportedCount: reports,
        backupsCompletedCount: backups,
        lastReviewPromptDate: lastReview,
        milestone: milestone,
        now: now,
      )) {
        final requested = await _ratingService.requestAutoReview();
        if (requested) {
          await _tracker.markReviewPrompted(now);
        }
        return;
      }

      if (EngagementRules.canPromptSupport(
        isSupporter: _tracker.isSupporter,
        firstOpenDate: firstOpen,
        actionsCount: actions,
        reportsExportedCount: reports,
        lastReviewPromptDate: lastReview,
        lastSupportPromptDate: await _tracker.getLastSupportPromptDate(),
        now: now,
      )) {
        if (!context.mounted) return;
        await _tracker.markSupportPrompted(now);
        if (!context.mounted) return;
        await showSupportPromptBottomSheet(context);
      }
    } catch (_) {
      // Never break user workflows if engagement storage or prompts fail.
    } finally {
      _isChecking = false;
    }
  }
}
