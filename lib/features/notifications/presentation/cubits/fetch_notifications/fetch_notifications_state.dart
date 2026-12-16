part of 'fetch_notifications_cubit.dart';

@immutable
sealed class FetchNotificationsState {}

final class FetchNotificationsInitial extends FetchNotificationsState {}

final class FetchNotificationsLoading extends FetchNotificationsState {}

final class FetchNotificationsSuccess extends FetchNotificationsState {
  FetchNotificationsSuccess({required this.notifications});

  final List<NotificationEntity> notifications;
}

final class FetchNotificationsError extends FetchNotificationsState {
  FetchNotificationsError({required this.message});

  final String message;
}
