import '../../domain/entities/client_statement_entity.dart';
import '../../domain/entities/report_date_range.dart';
import '../../domain/entities/statement_transaction_entity.dart';

/// Maps raw SQLite client & ledger rows into a chronological [ClientStatementEntity].
class ClientStatementModel {
  const ClientStatementModel._();

  static ClientStatementEntity fromDatabaseRows({
    required Map<String, dynamic> clientRow,
    required List<Map<String, dynamic>> ledgerRows,
    required ReportDateRange dateRange,
  }) {
    var runningBalance = 0.0;
    var periodDebts = 0.0;
    var periodPayments = 0.0;
    double? closingBalanceInPeriod;
    final filteredTransactions = <StatementTransactionEntity>[];

    for (final row in ledgerRows) {
      final isDebt = row['type'] == 'debt';
      final amount = (row['amount'] as num?)?.toDouble() ?? 0.0;
      runningBalance += isDebt ? amount : -amount;

      final dateText = row['date']?.toString() ?? '';
      final parsedDate = DateTime.tryParse(dateText);
      final inRange =
          dateRange.preset == ReportDatePreset.allTime ||
          (parsedDate != null && dateRange.contains(parsedDate));

      if (!inRange) {
        if (dateRange.endDate == null ||
            (parsedDate != null && !parsedDate.isAfter(dateRange.endDate!))) {
          closingBalanceInPeriod = runningBalance;
        }
        continue;
      }

      if (isDebt) {
        periodDebts += amount;
      } else {
        periodPayments += amount;
      }
      closingBalanceInPeriod = runningBalance;

      filteredTransactions.add(
        StatementTransactionEntity(
          id: row['id'] as int,
          dateText: dateText,
          parsedDate: parsedDate,
          isDebt: isDebt,
          amount: amount,
          runningBalance: runningBalance,
          description: _cleanOptional(row['description'] as String?),
        ),
      );
    }

    final netBalance =
        dateRange.preset == ReportDatePreset.allTime
            ? runningBalance
            : (closingBalanceInPeriod ?? 0.0);

    return ClientStatementEntity(
      clientId: clientRow['id'] as int,
      clientName: (clientRow['name'] as String?)?.trim() ?? '',
      phoneNumber: _cleanOptional(clientRow['phone'] as String?),
      address: _cleanOptional(clientRow['address'] as String?),
      totalDebts: periodDebts,
      totalPayments: periodPayments,
      netBalance: netBalance,
      transactions: filteredTransactions,
      generatedAt: DateTime.now(),
    );
  }

  static String? _cleanOptional(String? value) {
    final trimmed = value?.trim();
    if (trimmed == null || trimmed.isEmpty) return null;
    return trimmed;
  }
}
