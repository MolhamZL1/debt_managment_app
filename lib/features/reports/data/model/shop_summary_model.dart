import '../../domain/entities/report_date_range.dart';
import '../../domain/entities/shop_client_summary_entity.dart';
import '../../domain/entities/shop_summary_entity.dart';

/// Maps aggregated SQLite client and transaction rows into [ShopSummaryEntity].
class ShopSummaryModel {
  const ShopSummaryModel._();

  static ShopSummaryEntity fromDatabaseRows(
    List<Map<String, dynamic>> rows, {
    List<Map<String, dynamic>> transactionRows = const [],
    ReportDateRange dateRange = const ReportDateRange.allTime(),
  }) {
    final usePeriod = dateRange.preset != ReportDatePreset.allTime;
    final periodDebtsByClient = <int, double>{};
    final periodPaymentsByClient = <int, double>{};

    if (usePeriod) {
      for (final tx in transactionRows) {
        final date = DateTime.tryParse((tx['date'] as String?) ?? '');
        if (date == null || !dateRange.contains(date)) continue;
        final clientId = tx['client_id'] as int;
        final amount = (tx['amount'] as num?)?.toDouble() ?? 0.0;
        if (tx['type'] == 'debt') {
          periodDebtsByClient[clientId] = (periodDebtsByClient[clientId] ?? 0) + amount;
        } else {
          periodPaymentsByClient[clientId] = (periodPaymentsByClient[clientId] ?? 0) + amount;
        }
      }
    }

    var totalDebts = 0.0;
    var totalPayments = 0.0;
    var netReceivables = 0.0;
    var indebtedCount = 0;
    var settledCount = 0;

    final clients = rows.map((row) {
      final id = row['id'] as int;
      final balance = (row['balance'] as num?)?.toDouble() ?? 0.0;
      final debts =
          usePeriod
              ? (periodDebtsByClient[id] ?? 0.0)
              : ((row['total_debts'] as num?)?.toDouble() ?? 0.0);
      final payments =
          usePeriod
              ? (periodPaymentsByClient[id] ?? 0.0)
              : ((row['total_payments'] as num?)?.toDouble() ?? 0.0);

      totalDebts += debts;
      totalPayments += payments;
      netReceivables += balance;
      if (balance > 0) {
        indebtedCount++;
      } else {
        settledCount++;
      }

      return ShopClientSummaryEntity(
        id: id,
        name: (row['name'] as String?)?.trim() ?? '',
        phoneNumber: _cleanOptional(row['phone'] as String?),
        address: _cleanOptional(row['address'] as String?),
        totalDebts: debts,
        totalPayments: payments,
        balance: balance,
        lastTransactionDate: _cleanOptional(row['last_transaction_date'] as String?),
      );
    }).toList();

    return ShopSummaryEntity(
      totalDebts: totalDebts,
      totalPayments: totalPayments,
      netPeriodMovement: totalDebts - totalPayments,
      netReceivables: netReceivables,
      indebtedClientsCount: indebtedCount,
      settledClientsCount: settledCount,
      clients: clients,
      dateRange: dateRange,
      generatedAt: DateTime.now(),
    );
  }

  static String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    return (trimmed == null || trimmed.isEmpty) ? null : trimmed;
  }
}
