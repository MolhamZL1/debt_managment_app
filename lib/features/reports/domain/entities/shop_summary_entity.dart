import 'shop_client_summary_entity.dart';

/// Complete dataset for the shop-wide summary report across all customers.
class ShopSummaryEntity {
  const ShopSummaryEntity({
    required this.totalDebts,
    required this.totalPayments,
    required this.netReceivables,
    required this.indebtedClientsCount,
    required this.settledClientsCount,
    required this.clients,
    required this.generatedAt,
  });

  final double totalDebts;
  final double totalPayments;
  final double netReceivables;
  final int indebtedClientsCount;
  final int settledClientsCount;
  final List<ShopClientSummaryEntity> clients;
  final DateTime generatedAt;
}
