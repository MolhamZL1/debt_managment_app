/// Chronological statement line item with cumulative running balance.
class StatementTransactionEntity {
  const StatementTransactionEntity({
    required this.id,
    required this.dateText,
    required this.parsedDate,
    required this.isDebt,
    required this.amount,
    required this.runningBalance,
    this.description,
  });

  final int id;
  final String dateText;
  final DateTime? parsedDate;
  final bool isDebt;
  final double amount;
  final double runningBalance;
  final String? description;
}
