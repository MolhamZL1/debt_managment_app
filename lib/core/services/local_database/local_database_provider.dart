import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'local_database_schema.dart';

class LocalDatabaseProvider {
  static const _databaseName = 'sajilha_local.db';
  static const _databaseVersion = 1;

  Database? _database;

  Future<String> get databasePath async {
    return join(await getDatabasesPath(), _databaseName);
  }

  Future<Database> get database async {
    _database ??= await _openDatabase();
    return _database!;
  }

  Future<void> checkpoint() async {
    final db = await database;
    await db.rawQuery('PRAGMA wal_checkpoint(TRUNCATE)');
  }

  Future<void> close() async {
    final db = _database;
    if (db == null) return;

    await db.close();
    _database = null;
  }

  Future<void> reopen() async {
    await close();
    _database = await _openDatabase();
  }

  Future<Database> _openDatabase() async {
    final path = await databasePath;

    return openDatabase(
      path,
      version: _databaseVersion,
      onConfigure: LocalDatabaseSchema.configure,
      onCreate: LocalDatabaseSchema.create,
    );
  }
}
