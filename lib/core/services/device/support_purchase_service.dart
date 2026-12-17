import 'dart:async';

import 'package:in_app_purchase/in_app_purchase.dart';

/// Wraps store in-app purchase operations for optional support tiers.
class SupportPurchaseService {
  SupportPurchaseService({InAppPurchase? inAppPurchase})
    : _inAppPurchase = inAppPurchase;

  static const Set<String> productIds = {
    'support_coffee',
    'support_small',
    'support_big',
  };

  InAppPurchase? _inAppPurchase;
  StreamController<List<PurchaseDetails>>? _purchaseController;
  StreamSubscription<List<PurchaseDetails>>? _purchaseSubscription;

  InAppPurchase get _client => _inAppPurchase ??= InAppPurchase.instance;

  Stream<List<PurchaseDetails>> get purchaseStream {
    _purchaseController ??= StreamController<List<PurchaseDetails>>.broadcast(
      onListen: _startListening,
    );
    return _purchaseController!.stream;
  }

  void _startListening() {
    if (_purchaseSubscription != null) return;
    try {
      _purchaseSubscription = _client.purchaseStream.listen(
        (purchases) => _purchaseController?.add(purchases),
        onError: (Object error, StackTrace stackTrace) {
          _purchaseController?.addError(error, stackTrace);
        },
      );
    } catch (error, stackTrace) {
      _purchaseController?.addError(error, stackTrace);
    }
  }

  Future<bool> isAvailable() async {
    try {
      return await _client.isAvailable();
    } catch (_) {
      return false;
    }
  }

  Future<List<ProductDetails>> fetchProducts() async {
    final response = await _client.queryProductDetails(productIds);
    if (response.error != null) {
      throw Exception(response.error!.message);
    }
    final products = response.productDetails.toList();
    products.sort((a, b) => _productOrder(a.id).compareTo(_productOrder(b.id)));
    return products;
  }

  Future<bool> buyConsumable(ProductDetails product) {
    final purchaseParam = PurchaseParam(productDetails: product);
    return _client.buyConsumable(
      purchaseParam: purchaseParam,
      autoConsume: true,
    );
  }

  Future<void> restorePurchases() => _client.restorePurchases();

  Future<void> completePurchase(PurchaseDetails purchase) async {
    if (!purchase.pendingCompletePurchase) return;
    await _client.completePurchase(purchase);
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
    _purchaseSubscription = null;
    await _purchaseController?.close();
    _purchaseController = null;
  }
}
