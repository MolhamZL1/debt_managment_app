import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/di/get_it_service.dart';
import '../../../../../core/services/engagement/engagement_milestone.dart';
import '../../../../../core/services/engagement/engagement_prompt_coordinator.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/custom_snack_bar.dart';
import '../../../../../core/utils/show_err_dialog.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/backup_status.dart';
import '../../cubits/backup/backup_cubit.dart';
import 'settings_app_section.dart';
import 'settings_backup_section.dart';
import 'settings_help_section.dart';
import 'settings_support_section.dart';

/// Main scrollable body of [SettingsView] listening to backup feedback.
class SettingsViewBody extends StatelessWidget {
  const SettingsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = S.of(context);

    return BlocListener<BackupCubit, BackupState>(
      listener: _onBackupStateChanged,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          const SettingsAppSection(),
          const SizedBox(height: 22),
          const SettingsBackupSection(),
          const SizedBox(height: 22),
          const SettingsSupportSection(),
          const SizedBox(height: 22),
          const SettingsHelpSection(),
          const SizedBox(height: 20),
          Center(
            child: Text(
              l10n.versionLabel,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.white54 : AppColors.textGrey,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onBackupStateChanged(BuildContext context, BackupState state) {
    switch (state) {
      case BackupSuccess(:final action, :final message):
        customshowSnackBar(context, massege: message);
        if (action == BackupActionType.create) {
          getIt.get<EngagementPromptCoordinator>().onMilestoneCompleted(
            context,
            EngagementMilestone.backupCompleted,
          );
        }
      case BackupCanceled(:final message):
        customshowSnackBar(context, massege: message);
      case BackupError(:final action, :final message):
        showerrorDialog(
          context: context,
          title:
              action == BackupActionType.create
                  ? 'فشل النسخ الاحتياطي'
                  : 'فشل الاسترجاع',
          description: message,
        );
      case BackupInitial():
      case BackupLoading():
        break;
    }
  }
}
