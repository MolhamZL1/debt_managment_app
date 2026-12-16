import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/notification_entity.dart';
import '../../../domain/repo/notifications_repo.dart';

part 'fetch_notifications_state.dart';

/// Single-action cubit responsible for fetching notifications.
class FetchNotificationsCubit extends Cubit<FetchNotificationsState> {
  FetchNotificationsCubit(this._notificationsRepo)
    : super(FetchNotificationsInitial());

  final NotificationsRepo _notificationsRepo;

  Future<void> fetchNotifications() async {
    emit(FetchNotificationsLoading());
    final result = await _notificationsRepo.getNotifications();
    result.fold(
      (failure) => emit(FetchNotificationsError(message: failure.errMessage)),
      (notifications) =>
          emit(FetchNotificationsSuccess(notifications: notifications)),
    );
  }
}
