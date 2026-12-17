/// Per-customer balance summary row for the shop-wide debt report.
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
  final double totalDebts;
  final double totalPayments;
  final double balance;
  final String? lastTransactionDate;

  bool get isIndebted => balance > 0;
  bool get hasCredit => balance < 0;
}
