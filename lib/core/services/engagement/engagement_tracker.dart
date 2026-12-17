import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'engagement_milestone.dart';

/// Persists user engagement metrics, review status, and supporter state.
class EngagementTracker {
  EngagementTracker({
    Future<SharedPreferences> Function()? prefsProvider,
    DateTime Function()? clock,
  }) : _prefsProvider = prefsProvider ?? SharedPreferences.getInstance,
       _clock = clock ?? DateTime.now;

  static const String firstOpenDateKey = 'first_open_date';
  static const String actionsCountKey = 'actions_count';
  static const String reportsExportedCountKey = 'reports_exported_count';
  static const String backupsCountKey = 'backups_completed_count';
  static const String lastReviewPromptDateKey = 'last_review_prompt_date';
  static const String hasRatedKey = 'has_rated';
  static const String lastSupportPromptDateKey = 'last_support_prompt_date';
  static const String isSupporterKey = 'is_supporter';

  final Future<SharedPreferences> Function() _prefsProvider;
  final DateTime Function() _clock;
  final ValueNotifier<bool> supporterNotifier = ValueNotifier<bool>(false);

  bool get isSupporter => supporterNotifier.value;
  DateTime now() => _clock();

  Future<SharedPreferences> _prefs() => _prefsProvider();

  Future<void> ensureInitialized() async {
    final prefs = await _prefs();
    if (!prefs.containsKey(firstOpenDateKey)) {
      await prefs.setString(firstOpenDateKey, _clock().toIso8601String());
    }
    supporterNotifier.value = prefs.getBool(isSupporterKey) ?? false;
  }

  Future<void> recordMilestone(EngagementMilestone milestone) async {
    await ensureInitialized();
    final prefs = await _prefs();
    await prefs.setInt(actionsCountKey, (prefs.getInt(actionsCountKey) ?? 0) + 1);
    if (milestone == EngagementMilestone.reportExported) {
      await prefs.setInt(
        reportsExportedCountKey,
        (prefs.getInt(reportsExportedCountKey) ?? 0) + 1,
      );
    } else if (milestone == EngagementMilestone.backupCompleted) {
      await prefs.setInt(backupsCountKey, (prefs.getInt(backupsCountKey) ?? 0) + 1);
    }
  }

  Future<DateTime?> getFirstOpenDate() => _readDate(firstOpenDateKey);
  Future<DateTime?> getLastReviewPromptDate() => _readDate(lastReviewPromptDateKey);
  Future<DateTime?> getLastSupportPromptDate() => _readDate(lastSupportPromptDateKey);
  Future<int> getActionsCount() async => (await _prefs()).getInt(actionsCountKey) ?? 0;
  Future<int> getReportsExportedCount() async =>
      (await _prefs()).getInt(reportsExportedCountKey) ?? 0;
  Future<int> getBackupsCompletedCount() async =>
      (await _prefs()).getInt(backupsCountKey) ?? 0;
  Future<bool> hasRated() async => (await _prefs()).getBool(hasRatedKey) ?? false;

  Future<void> markReviewPrompted([DateTime? at]) async =>
      (await _prefs()).setString(lastReviewPromptDateKey, (at ?? _clock()).toIso8601String());

  Future<void> markSupportPrompted([DateTime? at]) async =>
      (await _prefs()).setString(lastSupportPromptDateKey, (at ?? _clock()).toIso8601String());

  Future<void> markRated() async => (await _prefs()).setBool(hasRatedKey, true);

  Future<void> markSupporter() async {
    final prefs = await _prefs();
    await prefs.setBool(isSupporterKey, true);
    supporterNotifier.value = true;
  }

  Future<DateTime?> _readDate(String key) async {
    final raw = (await _prefs()).getString(key);
    return raw == null ? null : DateTime.tryParse(raw);
  }
}
