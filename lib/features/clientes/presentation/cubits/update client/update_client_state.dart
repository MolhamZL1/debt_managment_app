part of 'update_client_cubit.dart';

@immutable
sealed class UpdateClientState {}

final class UpdateClientInitial extends UpdateClientState {}

final class UpdateClientLoading extends UpdateClientState {}

final class UpdateClientSuccess extends UpdateClientState {}

final class UpdateClientError extends UpdateClientState {
  final String message;

  UpdateClientError({required this.message});
}
