import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/di/get_it_service.dart';
import '../../domain/repo/settings_backup_repo.dart';
import '../cubits/backup/backup_cubit.dart';
import 'widgets/settings_view_body.dart';

/// Settings tab providing [BackupCubit] and rendering [SettingsViewBody].
class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BackupCubit(getIt.get<SettingsBackupRepo>()),
      child: const SettingsViewBody(),
    );
  }
}
