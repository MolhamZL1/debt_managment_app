import 'dart:async';

import 'package:debt_managment_app/core/services/di/get_it_service.dart';
import 'package:debt_managment_app/core/services/device/support_purchase_service.dart';
import 'package:debt_managment_app/features/support/data/repo/support_repo_imp.dart';
import 'package:debt_managment_app/features/support/domain/entities/support_purchase_event.dart';
import 'package:debt_managment_app/features/support/domain/repo/support_repo.dart';
import 'package:debt_managment_app/features/support/presentation/views/support_view.dart';
import 'package:debt_managment_app/features/support/presentation/views/widgets/support_header_card.dart';
import 'package:debt_managment_app/features/support/presentation/views/widgets/support_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class _FakeSupportPurchaseService extends SupportPurchaseService {
  _FakeSupportPurchaseService({
    this.available = true,
    this.products = const [],
  });

  bool available;
  List<ProductDetails> products;
  final List<PurchaseDetails> completedPurchases = [];
  final StreamController<List<PurchaseDetails>> _controller =
      StreamController<List<PurchaseDetails>>.broadcast();

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => _controller.stream;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<List<ProductDetails>> fetchProducts() async => products;

  @override
  Future<bool> buyConsumable(ProductDetails product) async => true;

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async {
    completedPurchases.add(purchase);
  }

  void emitPurchases(List<PurchaseDetails> purchases) {
    _controller.add(purchases);
  }

  @override
  Future<void> dispose() async {
    await _controller.close();
  }
}

PurchaseDetails _buildPurchase(
  String productId,
  PurchaseStatus status, {
  bool pendingComplete = true,
  String? errorMessage,
}) {
  final details = PurchaseDetails(
    purchaseID: 'purchase_$productId',
    productID: productId,
    verificationData: PurchaseVerificationData(
      localVerificationData: '',
      serverVerificationData: '',
      source: 'google_play',
    ),
    transactionDate: '0',
    status: status,
  )..pendingCompletePurchase = pendingComplete;
  if (errorMessage != null) {
    details.error = IAPError(
      source: 'google_play',
      code: 'error',
      message: errorMessage,
    );
  }
  return details;
}

void main() {
  final fakeProducts = [
    ProductDetails(
      id: 'support_coffee',
      title: 'Coffee',
      description: 'Buy a coffee',
      price: '\$1.99',
      rawPrice: 1.99,
      currencyCode: 'USD',
    ),
    ProductDetails(
      id: 'support_small',
      title: 'Small',
      description: 'Small support',
      price: '\$4.99',
      rawPrice: 4.99,
      currencyCode: 'USD',
    ),
  ];

  tearDown(() async {
    await getIt.reset();
  });

  test('SupportRepoImp returns failure when store is unavailable', () async {
    final service = _FakeSupportPurchaseService(available: false);
    final repo = SupportRepoImp(supportPurchaseService: service);

    final result = await repo.fetchProducts();

    expect(result.isLeft(), isTrue);
    await service.dispose();
  });

  test('SupportRepoImp caches products, delegates buy, and completes purchases', () async {
    final service = _FakeSupportPurchaseService(products: fakeProducts);
    final repo = SupportRepoImp(supportPurchaseService: service);

    final fetched = await repo.fetchProducts();
    expect(fetched.isRight(), isTrue);

    final events = <SupportPurchaseEvent>[];
    final sub = repo.purchaseEvents.listen(events.add);

    final buyResult = await repo.buyProduct('support_coffee');
    expect(buyResult.isRight(), isTrue);

    service.emitPurchases([
      _buildPurchase('support_coffee', PurchaseStatus.purchased),
    ]);
    await Future<void>.delayed(Duration.zero);

    expect(service.completedPurchases, hasLength(1));
    expect(events, hasLength(1));
    expect(events.single.type, SupportPurchaseEventType.purchased);
    expect(events.single.productId, 'support_coffee');

    await sub.cancel();
    await service.dispose();
  });

  testWidgets('showSupportBottomSheet opens modal bottom sheet and completes purchase', (
    tester,
  ) async {
    final service = _FakeSupportPurchaseService(products: fakeProducts);
    final repo = SupportRepoImp(supportPurchaseService: service);
    getIt.registerSingleton<SupportPurchaseService>(service);
    getIt.registerSingleton<SupportRepo>(repo);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () => showSupportBottomSheet(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byType(SupportHeaderCard), findsOneWidget);
    expect(find.byType(SupportItemCard), findsNWidgets(2));
    expect(find.text('ادعمني بقهوة'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'دعم').first);
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    service.emitPurchases([
      _buildPurchase('support_coffee', PurchaseStatus.purchased),
    ]);
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('شكراً لدعمك للتطبيق.'), findsOneWidget);

    await service.dispose();
  });
}
