import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/support_product_entity.dart';
import '../entities/support_purchase_event.dart';

/// Contract for loading support products and initiating store purchases.
abstract class SupportRepo {
  Stream<SupportPurchaseEvent> get purchaseEvents;

  Future<Either<Failure, List<SupportProductEntity>>> fetchProducts();

  Future<Either<Failure, void>> buyProduct(String productId);

  Future<Either<Failure, void>> restorePurchases();
}
