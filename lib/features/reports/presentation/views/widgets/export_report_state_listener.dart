import 'package:flutter/material.dart';

import '../../../../../core/services/di/get_it_service.dart';
import '../../../../../core/services/engagement/engagement_milestone.dart';
import '../../../../../core/services/engagement/engagement_prompt_coordinator.dart';
import '../../../../../core/utils/custom_snack_bar.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/export_report/export_report_cubit.dart';

/// Displays localized feedback and closes the sheet when export finishes.
void handleExportReportState({
  required BuildContext sheetContext,
  required BuildContext parentContext,
  required ExportReportState state,
  required S l10n,
}) {
  if (state is ExportReportError) {
    if (parentContext.mounted) {
      customshowSnackBar(parentContext, massege: l10n.reportFailed);
    }
    return;
  }
  if (state is! ExportReportSuccess) return;

  final msg = switch (state.messageKind) {
    ExportMessageKind.saved => l10n.reportSavedSuccessfully,
    ExportMessageKind.saveCanceled => l10n.reportSaveCanceled,
    ExportMessageKind.openFailed => l10n.reportFailed,
    null => null,
  };
  if (msg != null && parentContext.mounted) {
    customshowSnackBar(parentContext, massege: msg);
  }
  final shouldClose =
      state.action != ExportActionKind.save ||
      state.messageKind == ExportMessageKind.saved;
  if (shouldClose && sheetContext.mounted) {
    Navigator.pop(sheetContext);
  }
  final exportedReport =
      state.action != ExportActionKind.whatsappSummary &&
      state.messageKind != ExportMessageKind.saveCanceled &&
      state.messageKind != ExportMessageKind.openFailed;
  if (exportedReport && parentContext.mounted) {
    getIt.get<EngagementPromptCoordinator>().onMilestoneCompleted(
      parentContext,
      EngagementMilestone.reportExported,
    );
  }
}
