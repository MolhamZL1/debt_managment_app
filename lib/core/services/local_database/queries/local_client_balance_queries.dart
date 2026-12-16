import 'package:sqflite/sqflite.dart';

import '../core/local_database_helpers.dart';

/// Executes client balance aggregation and detail queries.
class LocalClientBalanceQueries {
  const LocalClientBalanceQueries(this._database);

  final Future<Database> Function() _database;

  Future<List<Map<String, dynamic>>> list(
    String category,
    Map<String, dynamic>? query,
  ) async {
    final db = await _database();
    final rows = await db.rawQuery('''
      $_clientsWithBalanceSql
      GROUP BY c.id
      ORDER BY last_transaction_date DESC, c.id DESC
      ''');
    final filtered = rows.where((row) => _matchesCategory(row, category));

    return filtered
        .skip(LocalDatabaseHelpers.offsetFrom(query))
        .take(LocalDatabaseHelpers.pageSize)
        .toList();
  }

  Future<Map<String, dynamic>> get(int id) async {
    final db = await _database();
    final rows = await db.rawQuery(
      '''
      $_clientsWithBalanceSql
      WHERE c.id = ?
      GROUP BY c.id
      LIMIT 1
      ''',
      [id],
    );

    if (rows.isEmpty) {
      throw StateError('العميل غير موجود');
    }

    return rows.first;
  }

  bool _matchesCategory(Map<String, dynamic> row, String category) {
    final remaining = (row['remaining'] as num?)?.toDouble() ?? 0;
    return switch (category) {
      'debt' || 'late' => remaining > 0,
      'clear' => remaining <= 0,
      _ => true,
    };
  }

  static const _clientsWithBalanceSql = '''
      SELECT
        c.id,
        c.name,
        c.phone,
        c.address,
        COALESCE(d.total_debts, 0) - COALESCE(p.total_payments, 0) AS remaining,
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
    ''';
}
