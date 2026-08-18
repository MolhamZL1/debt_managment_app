import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

enum SupportPurchaseEventType { pending, purchased, error, canceled }

class SupportPurchaseEvent {
  const SupportPurchaseEvent({
    required this.type,
    this.productId,
    this.message,
  });

  final SupportPurchaseEventType type;
  final String? productId;
  final String? message;
}

class SupportPurchaseService {
  SupportPurchaseService({InAppPurchase? inAppPurchase})
    : _inAppPurchase = inAppPurchase ?? InAppPurchase.instance {
    _listenToPurchases();
  }

  static const productIds = {'support_coffee', 'support_small', 'support_big'};

  final InAppPurchase _inAppPurchase;
  final StreamController<SupportPurchaseEvent> _eventsController =
      StreamController<SupportPurchaseEvent>.broadcast();

  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;

  Stream<SupportPurchaseEvent> get events => _eventsController.stream;

  Future<bool> isAvailable() {
    return _inAppPurchase.isAvailable();
  }

  Future<List<ProductDetails>> loadProducts() async {
    final response = await _inAppPurchase.queryProductDetails(productIds);
    if (response.error != null) {
      throw Exception(response.error!.message);
    }

    final products = response.productDetails.toList();
    products.sort((a, b) {
      return _productOrder(a.id).compareTo(_productOrder(b.id));
    });

    return products;
  }

  Future<bool> buy(ProductDetails product) {
    final purchaseParam = PurchaseParam(productDetails: product);
    return _inAppPurchase.buyConsumable(
      purchaseParam: purchaseParam,
      autoConsume: true,
    );
  }

  void _listenToPurchases() {
    _purchaseSubscription ??= _inAppPurchase.purchaseStream.listen(
      _handlePurchases,
      onError: (_) {
        _eventsController.add(
          const SupportPurchaseEvent(
            type: SupportPurchaseEventType.error,
            message: 'تعذر متابعة عملية الشراء.',
          ),
        );
      },
    );
  }

  Future<void> _handlePurchases(List<PurchaseDetails> purchases) async {
    for (final purchase in purchases) {
      if (!productIds.contains(purchase.productID)) {
        continue;
      }

      await _handlePurchase(purchase);
    }
  }

  Future<void> _handlePurchase(PurchaseDetails purchase) async {
    switch (purchase.status) {
      case PurchaseStatus.pending:
        _eventsController.add(
          SupportPurchaseEvent(
            type: SupportPurchaseEventType.pending,
            productId: purchase.productID,
          ),
        );
      case PurchaseStatus.purchased:
      case PurchaseStatus.restored:
        await _completeIfNeeded(purchase);
        _eventsController.add(
          SupportPurchaseEvent(
            type: SupportPurchaseEventType.purchased,
            productId: purchase.productID,
          ),
        );
      case PurchaseStatus.error:
        await _completeIfNeeded(purchase);
        _eventsController.add(
          SupportPurchaseEvent(
            type: SupportPurchaseEventType.error,
            productId: purchase.productID,
            message: purchase.error?.message,
          ),
        );
      case PurchaseStatus.canceled:
        await _completeIfNeeded(purchase);
        _eventsController.add(
          SupportPurchaseEvent(
            type: SupportPurchaseEventType.canceled,
            productId: purchase.productID,
          ),
        );
    }
  }

  Future<void> _completeIfNeeded(PurchaseDetails purchase) async {
    if (!purchase.pendingCompletePurchase) return;
    await _inAppPurchase.completePurchase(purchase);
  }

  int _productOrder(String productId) {
    return switch (productId) {
      'support_coffee' => 0,
      'support_small' => 1,
      'support_big' => 2,
      _ => 99,
    };
  }

  Future<void> dispose() async {
    await _purchaseSubscription?.cancel();
    await _eventsController.close();
  }
}
