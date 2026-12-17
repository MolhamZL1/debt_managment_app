import 'statement_transaction_entity.dart';

/// Complete dataset required to render a customer account statement.
class ClientStatementEntity {
  const ClientStatementEntity({
    required this.clientId,
    required this.clientName,
    this.phoneNumber,
    this.address,
    required this.totalDebts,
    required this.totalPayments,
    required this.netBalance,
    required this.transactions,
    required this.generatedAt,
  });

  final int clientId;
  final String clientName;
  final String? phoneNumber;
  final String? address;
  final double totalDebts;
  final double totalPayments;
  final double netBalance;
  final List<StatementTransactionEntity> transactions;
  final DateTime generatedAt;
}
