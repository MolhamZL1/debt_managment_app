import 'package:sqflite/sqflite.dart';

import '../core/local_database_helpers.dart';
import '../core/local_database_tables.dart';
import 'local_client_balance_queries.dart';

/// Client CRUD and search queries, delegating balance lookups to [LocalClientBalanceQueries].
class LocalClientQueries {
  LocalClientQueries(this._database)
    : _balanceQueries = LocalClientBalanceQueries(_database);

  final Future<Database> Function() _database;
  final LocalClientBalanceQueries _balanceQueries;

  Future<int> add(Map<String, dynamic>? data) async {
    final db = await _database();
    final now = LocalDatabaseHelpers.now();

    return db.insert(LocalDatabaseTables.clients, {
      'name': data?['name'],
      'phone': data?['phone'],
      'address': data?['address'],
      'created_at': now,
      'updated_at': now,
    });
  }

  Future<int> delete(int id) async {
    final db = await _database();
    return db.delete(
      LocalDatabaseTables.clients,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Updates the client's phone number and address. Empty values are stored as null.
  Future<int> update(int id, dynamic data) async {
    final db = await _database();
    final now = LocalDatabaseHelpers.now();
    final rawPhone = (data?['phone'] as String?)?.trim();
    final rawAddress = (data?['address'] as String?)?.trim();

    return db.update(
      LocalDatabaseTables.clients,
      {
        'phone': (rawPhone == null || rawPhone.isEmpty) ? null : rawPhone,
        'address':
            (rawAddress == null || rawAddress.isEmpty) ? null : rawAddress,
        'updated_at': now,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<List<Map<String, dynamic>>> list(
    String category,
    Map<String, dynamic>? query,
  ) => _balanceQueries.list(category, query);

  Future<Map<String, dynamic>> get(int id) => _balanceQueries.get(id);

  Future<List<Map<String, dynamic>>> search(String value) async {
    final query = value.trim();
    if (query.isEmpty) {
      return const [];
    }

    final db = await _database();
    return db.query(
      LocalDatabaseTables.clients,
      columns: ['id', 'name'],
      where: 'name LIKE ? OR phone LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
      orderBy: 'name ASC',
      limit: LocalDatabaseHelpers.pageSize,
    );
  }
}
