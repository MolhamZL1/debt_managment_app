part of 'support_purchase_cubit.dart';

@immutable
class SupportPurchaseState {
  const SupportPurchaseState({
    this.products = const [],
    this.isLoading = false,
    this.isPurchasing = false,
    this.selectedProductId,
    this.message,
    this.errorMessage,
    this.isStoreAvailable = true,
  });

  final List<ProductDetails> products;
  final bool isLoading;
  final bool isPurchasing;
  final String? selectedProductId;
  final String? message;
  final String? errorMessage;
  final bool isStoreAvailable;

  SupportPurchaseState copyWith({
    List<ProductDetails>? products,
    bool? isLoading,
    bool? isPurchasing,
    String? selectedProductId,
    String? message,
    String? errorMessage,
    bool? isStoreAvailable,
    bool clearMessage = false,
    bool clearError = false,
    bool clearSelectedProduct = false,
  }) {
    return SupportPurchaseState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      isPurchasing: isPurchasing ?? this.isPurchasing,
      selectedProductId:
          clearSelectedProduct
              ? null
              : selectedProductId ?? this.selectedProductId,
      message: clearMessage ? null : message ?? this.message,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      isStoreAvailable: isStoreAvailable ?? this.isStoreAvailable,
    );
  }
}
