import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/di/get_it_service.dart';
import '../../../../core/widgets/CustomErrorMessage.dart';
import '../../../../core/widgets/CustomLoading.dart';
import '../../../../generated/l10n.dart';
import '../../domain/repo/notifications_repo.dart';
import '../cubits/fetch_notifications/fetch_notifications_cubit.dart';
import 'widgets/notifications_view_body.dart';

/// Screen displaying active notifications grouped by type.
class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  static const String routename = '/notifications';

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return BlocProvider(
      create:
          (_) =>
              FetchNotificationsCubit(getIt.get<NotificationsRepo>())
                ..fetchNotifications(),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.notifications)),
        body: BlocBuilder<FetchNotificationsCubit, FetchNotificationsState>(
          builder: (context, state) => switch (state) {
            FetchNotificationsLoading() => const CustomLoading(),
            FetchNotificationsError(:final message) => CustomErrorMessage(
              message: message,
              onReload:
                  () =>
                      context
                          .read<FetchNotificationsCubit>()
                          .fetchNotifications(),
            ),
            FetchNotificationsSuccess(:final notifications) =>
              NotificationsViewBody(notifications: notifications),
            FetchNotificationsInitial() => const SizedBox.shrink(),
          },
        ),
      ),
    );
  }
}
