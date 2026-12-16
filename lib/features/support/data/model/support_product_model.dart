import 'package:in_app_purchase/in_app_purchase.dart';

import '../../domain/entities/support_product_entity.dart';

/// Data model mapping store [ProductDetails] into [SupportProductEntity].
class SupportProductModel extends SupportProductEntity {
  const SupportProductModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
  });

  factory SupportProductModel.fromProductDetails(ProductDetails details) {
    return SupportProductModel(
      id: details.id,
      title: details.title,
      description: details.description,
      price: details.price,
    );
  }
}
