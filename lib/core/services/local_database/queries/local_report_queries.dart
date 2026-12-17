import 'package:sqflite/sqflite.dart';

/// Reads unpaginated customer statements and shop-wide summary rows for exports.
class LocalReportQueries {
  const LocalReportQueries(this._database);

  final Future<Database> Function() _database;

  Future<Map<String, dynamic>> getClientInfo(int clientId) async {
    final db = await _database();
    final rows = await db.query(
      'clients',
      columns: ['id', 'name', 'phone', 'address'],
      where: 'id = ?',
      whereArgs: [clientId],
      limit: 1,
    );
    if (rows.isEmpty) {
      throw StateError('العميل غير موجود');
    }
    return rows.first;
  }

  /// Returns all debts and payments for [clientId] sorted chronologically ascending.
  Future<List<Map<String, dynamic>>> getClientLedgerAsc(int clientId) async {
    final db = await _database();
    return db.rawQuery(
      '''
      SELECT id, amount, description, debt_date AS date, 'debt' AS type
      FROM debts
      WHERE client_id = ?
      UNION ALL
      SELECT id, amount, notes AS description, payment_date AS date, 'payment' AS type
      FROM payments
      WHERE client_id = ?
      ORDER BY date ASC, id ASC
      ''',
      [clientId, clientId],
    );
  }

  /// Returns every client with lifetime debts, payments, remaining balance, and last activity.
  Future<List<Map<String, dynamic>>> getAllClientsSummary() async {
    final db = await _database();
    return db.rawQuery('''
      SELECT
        c.id,
        c.name,
        c.phone,
        c.address,
        COALESCE(d.total_debts, 0) AS total_debts,
        COALESCE(p.total_payments, 0) AS total_payments,
        COALESCE(d.total_debts, 0) - COALESCE(p.total_payments, 0) AS balance,
        NULLIF(MAX(COALESCE(d.last_debt_date, ''), COALESCE(p.last_payment_date, '')), '')
          AS last_transaction_date
      FROM clients c
      LEFT JOIN (
        SELECT client_id, SUM(amount) AS total_debts, MAX(debt_date) AS last_debt_date
        FROM debts
        GROUP BY client_id
      ) d ON d.client_id = c.id
      LEFT JOIN (
        SELECT client_id, SUM(amount) AS total_payments, MAX(payment_date) AS last_payment_date
        FROM payments
        GROUP BY client_id
      ) p ON p.client_id = c.id
      GROUP BY c.id
      ORDER BY balance DESC, c.name ASC
    ''');
  }

  /// Returns all debt and payment amounts across all clients for period aggregation.
  Future<List<Map<String, dynamic>>> getAllTransactions() async {
    final db = await _database();
    return db.rawQuery('''
      SELECT client_id, amount, debt_date AS date, 'debt' AS type
      FROM debts
      UNION ALL
      SELECT client_id, amount, payment_date AS date, 'payment' AS type
      FROM payments
    ''');
  }
}
