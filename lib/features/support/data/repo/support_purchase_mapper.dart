import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/services/device/support_purchase_service.dart';
import '../../domain/entities/support_purchase_event.dart';

/// Maps raw [PurchaseDetails] streams into domain [SupportPurchaseEvent]s.
class SupportPurchaseMapper {
  const SupportPurchaseMapper(this._service);

  final SupportPurchaseService _service;

  Stream<SupportPurchaseEvent> mapStream(Stream<List<PurchaseDetails>> source) {
    return source.asyncExpand(_mapBatch).transform(_errorTransformer());
  }

  Stream<SupportPurchaseEvent> _mapBatch(
    List<PurchaseDetails> purchases,
  ) async* {
    for (final purchase in purchases) {
      if (!SupportPurchaseService.productIds.contains(purchase.productID)) {
        continue;
      }
      if (purchase.status != PurchaseStatus.pending) {
        await _service.completePurchase(purchase);
      }
      yield switch (purchase.status) {
        PurchaseStatus.pending => SupportPurchaseEvent(
          type: SupportPurchaseEventType.pending,
          productId: purchase.productID,
        ),
        PurchaseStatus.purchased || PurchaseStatus.restored =>
          SupportPurchaseEvent(
            type: SupportPurchaseEventType.purchased,
            productId: purchase.productID,
          ),
        PurchaseStatus.error => SupportPurchaseEvent(
          type: SupportPurchaseEventType.error,
          productId: purchase.productID,
          message: purchase.error?.message,
        ),
        PurchaseStatus.canceled => SupportPurchaseEvent(
          type: SupportPurchaseEventType.canceled,
          productId: purchase.productID,
        ),
      };
    }
  }

  StreamTransformer<SupportPurchaseEvent, SupportPurchaseEvent>
  _errorTransformer() => StreamTransformer.fromHandlers(
    handleError:
        (_, __, sink) => sink.add(
          const SupportPurchaseEvent(
            type: SupportPurchaseEventType.error,
            message: 'تعذر متابعة عملية الشراء.',
          ),
        ),
  );
}
