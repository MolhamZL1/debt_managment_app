import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../reports/presentation/views/widgets/export_report_bottom_sheet.dart';
import '../../../domain/entities/backup_status.dart';
import '../../cubits/backup/backup_cubit.dart';
import 'backup_restore_confirm_dialog.dart';
import 'settings_card_section.dart';
import 'settings_divider.dart';
import 'settings_tile.dart';
import 'text_header_settings.dart';

/// Settings card for local SQLite backup creation and restoration.
class SettingsBackupSection extends StatelessWidget {
  const SettingsBackupSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocBuilder<BackupCubit, BackupState>(
      builder: (context, state) {
        final isBackingUp =
            state is BackupLoading && state.action == BackupActionType.create;
        final isRestoring =
            state is BackupLoading && state.action == BackupActionType.restore;
        final isBusy = isBackingUp || isRestoring;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextHeaderSettings(isArabic ? 'النسخ المحلي' : 'Local backup'),
            SettingsCardSection(
              children: [
                SettingsTile(
                  title: isArabic ? 'نسخ احتياطي' : 'Backup',
                  subtitle:
                      isArabic
                          ? 'اختيار مكان حفظ ملف قاعدة البيانات'
                          : 'Choose where to save a database file',
                  leadingIcon: Icons.save_alt_outlined,
                  accentColor: AppColors.primary,
                  onTap:
                      isBusy
                          ? null
                          : () => context.read<BackupCubit>().createBackup(),
                  trailingWidget: _trailing(isBackingUp),
                ),
                const SettingsDivider(),
                SettingsTile(
                  title: isArabic ? 'استرجاع نسخة' : 'Restore',
                  subtitle:
                      isArabic
                          ? 'استبدال البيانات الحالية من ملف .db'
                          : 'Replace current data from a .db file',
                  leadingIcon: Icons.restore_outlined,
                  accentColor: AppColors.error,
                  onTap: isBusy ? null : () => _confirmAndRestore(context),
                  trailingWidget: _trailing(isRestoring),
                ),
                const SettingsDivider(),
                SettingsTile(
                  title: S.of(context).shopSummaryReport,
                  subtitle: S.of(context).shopSummarySubtitle,
                  leadingIcon: Icons.assessment_outlined,
                  accentColor: AppColors.accentGold,
                  onTap: isBusy ? null : () => showExportReportBottomSheet(context),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _trailing(bool isLoading) {
    if (!isLoading) return const Icon(Icons.chevron_left_rounded);
    return const SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }

  Future<void> _confirmAndRestore(BuildContext context) async {
    final confirmed = await showBackupRestoreConfirmDialog(context);
    if (!confirmed || !context.mounted) return;
    await context.read<BackupCubit>().restoreBackup();
  }
}
