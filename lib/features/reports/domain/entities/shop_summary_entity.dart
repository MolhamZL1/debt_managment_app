import 'report_date_range.dart';
import 'shop_client_summary_entity.dart';

/// Complete dataset for the shop-wide summary report across all customers.
class ShopSummaryEntity {
  const ShopSummaryEntity({
    required this.totalDebts,
    required this.totalPayments,
    required this.netPeriodMovement,
    required this.netReceivables,
    required this.indebtedClientsCount,
    required this.settledClientsCount,
    required this.clients,
    required this.dateRange,
    required this.generatedAt,
  });

  final double totalDebts;
  final double totalPayments;
  final double netPeriodMovement;
  final double netReceivables;
  final int indebtedClientsCount;
  final int settledClientsCount;
  final List<ShopClientSummaryEntity> clients;
  final ReportDateRange dateRange;
  final DateTime generatedAt;
}
