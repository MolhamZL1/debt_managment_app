import '../../domain/entities/shop_client_summary_entity.dart';
import '../../domain/entities/shop_summary_entity.dart';

/// Maps aggregated SQLite client rows into a [ShopSummaryEntity].
class ShopSummaryModel {
  const ShopSummaryModel._();

  static ShopSummaryEntity fromDatabaseRows(List<Map<String, dynamic>> rows) {
    var totalDebts = 0.0;
    var totalPayments = 0.0;
    var netReceivables = 0.0;
    var indebtedCount = 0;
    var settledCount = 0;

    final clients =
        rows.map((row) {
          final debts = (row['total_debts'] as num?)?.toDouble() ?? 0.0;
          final payments = (row['total_payments'] as num?)?.toDouble() ?? 0.0;
          final balance = (row['balance'] as num?)?.toDouble() ?? 0.0;

          totalDebts += debts;
          totalPayments += payments;
          netReceivables += balance;
          if (balance > 0) {
            indebtedCount++;
          } else {
            settledCount++;
          }

          return ShopClientSummaryEntity(
            id: row['id'] as int,
            name: (row['name'] as String?)?.trim() ?? '',
            phoneNumber: _cleanOptional(row['phone'] as String?),
            address: _cleanOptional(row['address'] as String?),
            totalDebts: debts,
            totalPayments: payments,
            balance: balance,
            lastTransactionDate: _cleanOptional(
              row['last_transaction_date'] as String?,
            ),
          );
        }).toList();

    return ShopSummaryEntity(
      totalDebts: totalDebts,
      totalPayments: totalPayments,
      netReceivables: netReceivables,
      indebtedClientsCount: indebtedCount,
      settledClientsCount: settledCount,
      clients: clients,
      generatedAt: DateTime.now(),
    );
  }

  static String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
