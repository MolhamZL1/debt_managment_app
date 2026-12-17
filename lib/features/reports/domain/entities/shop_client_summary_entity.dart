/// Per-customer balance and period activity row for the shop-wide debt report.
class ShopClientSummaryEntity {
  const ShopClientSummaryEntity({
    required this.id,
    required this.name,
    this.phoneNumber,
    this.address,
    required this.totalDebts,
    required this.totalPayments,
    required this.balance,
    this.lastTransactionDate,
  });

  final int id;
  final String name;
  final String? phoneNumber;
  final String? address;

  /// Debts recorded for this customer within the selected period.
  final double totalDebts;

  /// Payments received from this customer within the selected period.
  final double totalPayments;

  /// Current overall remaining debt balance across all time (`> 0` means debt).
  final double balance;
  final String? lastTransactionDate;

  bool get isIndebted => balance > 0;
  bool get hasCredit => balance < 0;
}
