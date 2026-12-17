import '../local_database/core/local_database_provider.dart';

/// Provides notification-related database queries shared across tasks and repos.
class NotificationDataService {
  const NotificationDataService({
    required LocalDatabaseProvider databaseProvider,
  }) : _databaseProvider = databaseProvider;

  final LocalDatabaseProvider _databaseProvider;

  /// Returns clients with remaining balance > 0 and 14+ days since last activity.
  Future<List<Map<String, dynamic>>> fetchOverdueClients({
    int minDaysOverdue = 14,
  }) async {
    final db = await _databaseProvider.database;

    return db.rawQuery('''
      SELECT
        c.id,
        c.name,
        COALESCE(d.total_debts, 0) - COALESCE(p.total_payments, 0) AS remaining,
        CAST(
          julianday('now') - julianday(
            MAX(
              COALESCE(p.last_payment_date, '2000-01-01'),
              COALESCE(d.last_debt_date, '2000-01-01')
            )
          ) AS INTEGER
        ) AS days_since
      FROM clients c
      LEFT JOIN (
        SELECT client_id,
               SUM(amount) AS total_debts,
               MAX(debt_date) AS last_debt_date
        FROM debts
        GROUP BY client_id
      ) d ON d.client_id = c.id
      LEFT JOIN (
        SELECT client_id,
               SUM(amount) AS total_payments,
               MAX(payment_date) AS last_payment_date
        FROM payments
        GROUP BY client_id
      ) p ON p.client_id = c.id
      WHERE (COALESCE(d.total_debts, 0) - COALESCE(p.total_payments, 0)) > 0
        AND CAST(
              julianday('now') - julianday(
                MAX(
                  COALESCE(p.last_payment_date, '2000-01-01'),
                  COALESCE(d.last_debt_date, '2000-01-01')
                )
              ) AS INTEGER
            ) >= ?
      ORDER BY days_since DESC
    ''', [minDaysOverdue]);
  }
}
