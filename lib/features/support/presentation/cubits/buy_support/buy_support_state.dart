part of 'buy_support_cubit.dart';

@immutable
sealed class BuySupportState {}

final class BuySupportInitial extends BuySupportState {}

final class BuySupportLoading extends BuySupportState {
  BuySupportLoading({required this.productId});

  final String productId;
}

final class BuySupportPending extends BuySupportState {
  BuySupportPending({required this.message, this.productId});

  final String message;
  final String? productId;
}

final class BuySupportSuccess extends BuySupportState {
  BuySupportSuccess({required this.message, this.productId});

  final String message;
  final String? productId;
}

final class BuySupportCanceled extends BuySupportState {
  BuySupportCanceled({required this.message, this.productId});

  final String message;
  final String? productId;
}

final class BuySupportError extends BuySupportState {
  BuySupportError({required this.message, this.productId});

  final String message;
  final String? productId;
}
