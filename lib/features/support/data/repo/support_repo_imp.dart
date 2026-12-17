import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/services/device/support_purchase_service.dart';
import '../../../../core/services/engagement/engagement_tracker.dart';
import '../../domain/entities/support_product_entity.dart';
import '../../domain/entities/support_purchase_event.dart';
import '../../domain/repo/support_repo.dart';
import '../model/support_product_model.dart';
import 'support_purchase_mapper.dart';

/// Repository implementation delegating store operations to [SupportPurchaseService].
class SupportRepoImp implements SupportRepo {
  SupportRepoImp({
    required this.supportPurchaseService,
    EngagementTracker? engagementTracker,
  }) : _mapper = SupportPurchaseMapper(supportPurchaseService),
       _engagementTracker = engagementTracker;

  final SupportPurchaseService supportPurchaseService;
  final SupportPurchaseMapper _mapper;
  final EngagementTracker? _engagementTracker;
  final Map<String, ProductDetails> _productsById = {};

  @override
  Stream<SupportPurchaseEvent> get purchaseEvents =>
      _mapper.mapStream(supportPurchaseService.purchaseStream).asyncMap((event) async {
        if (event.type == SupportPurchaseEventType.purchased) {
          await _engagementTracker?.markSupporter();
        }
        return event;
      });

  @override
  Future<Either<Failure, List<SupportProductEntity>>> fetchProducts() async {
    try {
      if (!await supportPurchaseService.isAvailable()) {
        return const Left(ServerFailure(errMessage: 'خدمة الشراء غير متاحة حالياً.'));
      }
      final details = await supportPurchaseService.fetchProducts();
      _productsById
        ..clear()
        ..addEntries(details.map((item) => MapEntry(item.id, item)));
      return Right(details.map(SupportProductModel.fromProductDetails).toList());
    } catch (_) {
      return const Left(ServerFailure(errMessage: 'تعذر تحميل خيارات الدعم من Google Play.'));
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
      return const Left(ServerFailure(errMessage: 'حدث خطأ أثناء بدء عملية الشراء.'));
    }
  }

  @override
  Future<Either<Failure, void>> restorePurchases() async {
    try {
      if (!await supportPurchaseService.isAvailable()) {
        return const Left(ServerFailure(errMessage: 'خدمة الشراء غير متاحة حالياً.'));
      }
      await supportPurchaseService.restorePurchases();
      return const Right(null);
    } catch (_) {
      return const Left(ServerFailure(errMessage: 'تعذر استعادة المشتريات السابقة.'));
    }
  }
}
