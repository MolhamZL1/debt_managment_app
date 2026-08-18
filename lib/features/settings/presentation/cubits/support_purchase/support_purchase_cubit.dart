import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:debt_managment_app/core/services/support_purchase_service.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:meta/meta.dart';

part 'support_purchase_state.dart';

class SupportPurchaseCubit extends Cubit<SupportPurchaseState> {
  SupportPurchaseCubit(this._supportPurchaseService)
    : super(const SupportPurchaseState()) {
    _eventsSubscription = _supportPurchaseService.events.listen(_onEvent);
  }

  final SupportPurchaseService _supportPurchaseService;
  StreamSubscription<SupportPurchaseEvent>? _eventsSubscription;

  Future<void> loadProducts() async {
    emit(
      state.copyWith(
        isLoading: true,
        isStoreAvailable: true,
        clearError: true,
        clearMessage: true,
      ),
    );

    try {
      final isAvailable = await _supportPurchaseService.isAvailable();
      if (!isAvailable) {
        emit(
          state.copyWith(
            isLoading: false,
            isStoreAvailable: false,
            errorMessage: 'خدمة الشراء غير متاحة حالياً.',
          ),
        );
        return;
      }

      final products = await _supportPurchaseService.loadProducts();
      emit(state.copyWith(isLoading: false, products: products));
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'تعذر تحميل خيارات الدعم من Google Play.',
        ),
      );
    }
  }

  Future<void> buy(ProductDetails product) async {
    if (state.isPurchasing) return;

    emit(
      state.copyWith(
        isPurchasing: true,
        selectedProductId: product.id,
        clearError: true,
        clearMessage: true,
      ),
    );

    try {
      final started = await _supportPurchaseService.buy(product);
      if (!started) {
        emit(
          state.copyWith(
            isPurchasing: false,
            errorMessage: 'تعذر بدء عملية الشراء.',
            clearSelectedProduct: true,
          ),
        );
      }
    } catch (_) {
      emit(
        state.copyWith(
          isPurchasing: false,
          errorMessage: 'حدث خطأ أثناء بدء عملية الشراء.',
          clearSelectedProduct: true,
        ),
      );
    }
  }

  void _onEvent(SupportPurchaseEvent event) {
    switch (event.type) {
      case SupportPurchaseEventType.pending:
        emit(
          state.copyWith(
            isPurchasing: true,
            selectedProductId: event.productId,
            message: 'عملية الشراء قيد المعالجة.',
            clearError: true,
          ),
        );
      case SupportPurchaseEventType.purchased:
        emit(
          state.copyWith(
            isPurchasing: false,
            selectedProductId: event.productId,
            message: 'شكراً لدعمك للتطبيق.',
            clearError: true,
          ),
        );
      case SupportPurchaseEventType.error:
        emit(
          state.copyWith(
            isPurchasing: false,
            selectedProductId: event.productId,
            errorMessage: event.message ?? 'فشلت عملية الشراء.',
          ),
        );
      case SupportPurchaseEventType.canceled:
        emit(
          state.copyWith(
            isPurchasing: false,
            selectedProductId: event.productId,
            message: 'تم إلغاء عملية الشراء.',
            clearError: true,
          ),
        );
    }
  }

  @override
  Future<void> close() async {
    await _eventsSubscription?.cancel();
    return super.close();
  }
}
