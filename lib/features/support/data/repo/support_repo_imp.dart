import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/services/device/support_purchase_service.dart';
import '../../domain/entities/support_product_entity.dart';
import '../../domain/entities/support_purchase_event.dart';
import '../../domain/repo/support_repo.dart';
import '../model/support_product_model.dart';

/// Repository implementation delegating store operations to [SupportPurchaseService].
class SupportRepoImp implements SupportRepo {
  SupportRepoImp({required this.supportPurchaseService});

  final SupportPurchaseService supportPurchaseService;
  final Map<String, ProductDetails> _productsById = {};

  @override
  Stream<SupportPurchaseEvent> get purchaseEvents => supportPurchaseService
      .purchaseStream
      .asyncExpand(_mapPurchasesToEvents)
      .transform(_errorTransformer());

  @override
  Future<Either<Failure, List<SupportProductEntity>>> fetchProducts() async {
    try {
      if (!await supportPurchaseService.isAvailable()) {
        return const Left(
          ServerFailure(errMessage: 'خدمة الشراء غير متاحة حالياً.'),
        );
      }
      final details = await supportPurchaseService.fetchProducts();
      _productsById
        ..clear()
        ..addEntries(details.map((item) => MapEntry(item.id, item)));
      return Right(details.map(SupportProductModel.fromProductDetails).toList());
    } catch (_) {
      return const Left(
        ServerFailure(errMessage: 'تعذر تحميل خيارات الدعم من Google Play.'),
      );
    }
  }

  @override
  Future<Either<Failure, void>> buyProduct(String productId) async {
    final product = _productsById[productId];
    if (product == null) {
      return const Left(ServerFailure(errMessage: 'خيار الدعم غير متاح.'));
    }
    try {
      final started = await supportPurchaseService.buyConsumable(product);
      return started
          ? const Right(null)
          : const Left(ServerFailure(errMessage: 'تعذر بدء عملية الشراء.'));
    } catch (_) {
      return const Left(
        ServerFailure(errMessage: 'حدث خطأ أثناء بدء عملية الشراء.'),
      );
    }
  }

  Stream<SupportPurchaseEvent> _mapPurchasesToEvents(
    List<PurchaseDetails> purchases,
  ) async* {
    for (final purchase in purchases) {
      if (!SupportPurchaseService.productIds.contains(purchase.productID)) {
        continue;
      }
      if (purchase.status != PurchaseStatus.pending) {
        await supportPurchaseService.completePurchase(purchase);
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
    handleError: (_, __, sink) => sink.add(
      const SupportPurchaseEvent(
        type: SupportPurchaseEventType.error,
        message: 'تعذر متابعة عملية الشراء.',
      ),
    ),
  );
}
