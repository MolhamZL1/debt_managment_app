part of 'fetch_support_products_cubit.dart';

@immutable
sealed class FetchSupportProductsState {}

final class FetchSupportProductsInitial extends FetchSupportProductsState {}

final class FetchSupportProductsLoading extends FetchSupportProductsState {}

final class FetchSupportProductsSuccess extends FetchSupportProductsState {
  FetchSupportProductsSuccess({required this.products});

  final List<SupportProductEntity> products;
}

final class FetchSupportProductsError extends FetchSupportProductsState {
  FetchSupportProductsError({required this.message});

  final String message;
}
