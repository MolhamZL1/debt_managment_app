import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/support_purchase_event.dart';
import '../../../domain/repo/support_repo.dart';

part 'buy_support_state.dart';

/// Cubit handling support product purchase requests and stream events.
class BuySupportCubit extends Cubit<BuySupportState> {
  BuySupportCubit(this._supportRepo) : super(BuySupportInitial()) {
    _eventsSubscription = _supportRepo.purchaseEvents.listen(_onPurchaseEvent);
  }

  final SupportRepo _supportRepo;
  StreamSubscription<SupportPurchaseEvent>? _eventsSubscription;

  Future<void> buyProduct(String productId) async {
    if (state is BuySupportLoading || state is BuySupportPending) return;

    emit(BuySupportLoading(productId: productId));
    final result = await _supportRepo.buyProduct(productId);
    result.fold(
      (failure) => emit(
        BuySupportError(message: failure.errMessage, productId: productId),
      ),
      (_) {},
    );
  }

  Future<void> restorePurchases() async {
    if (state is BuySupportLoading || state is BuySupportPending) return;
    emit(BuySupportLoading(productId: 'restore'));
    final result = await _supportRepo.restorePurchases();
    result.fold(
      (failure) => emit(BuySupportError(message: failure.errMessage)),
      (_) => emit(BuySupportInitial()),
    );
  }

  void _onPurchaseEvent(SupportPurchaseEvent event) {
    switch (event.type) {
      case SupportPurchaseEventType.pending:
        emit(BuySupportPending(message: 'عملية الشراء قيد المعالجة.', productId: event.productId));
      case SupportPurchaseEventType.purchased:
        emit(BuySupportSuccess(message: 'شكراً لدعمك للتطبيق.', productId: event.productId));
      case SupportPurchaseEventType.error:
        emit(BuySupportError(message: event.message ?? 'فشلت عملية الشراء.', productId: event.productId));
      case SupportPurchaseEventType.canceled:
        emit(BuySupportCanceled(message: 'تم إلغاء عملية الشراء.', productId: event.productId));
    }
  }

  @override
  Future<void> close() async {
    await _eventsSubscription?.cancel();
    return super.close();
  }
}
