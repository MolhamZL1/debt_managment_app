import 'package:intl/intl.dart';

class ClientEntity {
  final int id;
  final String name;
  final String? phoneNumber;
  final String? address;
  final double amount;
  final String? lastTransaction;

  ClientEntity({
    required this.id,
    required this.lastTransaction,
    required this.name,
    required this.phoneNumber,
    required this.address,
    required this.amount,
  });

  bool isDebt() => amount > 0;

  bool isOverdueDebt({int minDaysOverdue = 14}) {
    if (!isDebt()) return false;
    final parsed =
        lastTransaction != null ? DateTime.tryParse(lastTransaction!) : null;
    if (parsed == null) return true;
    return DateTime.now().difference(parsed).inDays >= minDaysOverdue;
  }

  getFormattedAmount() {
    final formattedAmount = NumberFormat.compact(
      locale: 'ar',
    ).format(amount.abs());
    return formattedAmount;
  }
}
