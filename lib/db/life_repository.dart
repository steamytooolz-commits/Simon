import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/life.dart';

/// Local, offline save storage. Everything lives in a single SQLite database
/// on the device - no account, no network, no server bill.
class LifeRepository {
  static const _dbName = 'lifespan.db';
  static Database? _database;

  Future<Database> get _db async {
    if (_database != null) return _database!;
    final dir = await getDatabasesPath();
    final path = p.join(dir, _dbName);
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE lives(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            data TEXT NOT NULL,
            alive INTEGER NOT NULL,
            active INTEGER NOT NULL,
            updated INTEGER NOT NULL
          )
        ''');
        await db.execute(
          'CREATE TABLE meta(key TEXT PRIMARY KEY, value INTEGER NOT NULL)',
        );
        await db.insert('meta', {'key': 'legacy', 'value': 0});
      },
    );
    return _database!;
  }

  Future<int> save(Life life, {bool active = true}) async {
    final db = await _db;
    final values = {
      'data': life.encode(),
      'alive': life.alive ? 1 : 0,
      'active': active ? 1 : 0,
      'updated': DateTime.now().millisecondsSinceEpoch,
    };

    if (life.dbId != null) {
      await db.update('lives', values, where: 'id = ?', whereArgs: [life.dbId]);
      return life.dbId!;
    }

    final id = await db.insert('lives', values);
    life.dbId = id;
    return id;
  }

  Future<Life?> loadActive() async {
    final db = await _db;
    final rows = await db.query(
      'lives',
      where: 'active = 1 AND alive = 1',
      orderBy: 'updated DESC',
      limit: 1,
    );
    if (rows.isEmpty) return null;
    final life = Life.decode(rows.first['data'] as String);
    life.dbId = rows.first['id'] as int;
    return life;
  }

  Future<List<Life>> loadGraveyard() async {
    final db = await _db;
    final rows = await db.query(
      'lives',
      where: 'alive = 0',
      orderBy: 'updated DESC',
      limit: 60,
    );
    return rows.map((row) {
      final life = Life.decode(row['data'] as String);
      life.dbId = row['id'] as int;
      return life;
    }).toList();
  }

  Future<void> clearActive() async {
    final db = await _db;
    await db.update('lives', {'active': 0}, where: 'active = 1');
  }

  Future<int> legacyPoints() async {
    final db = await _db;
    final rows = await db.query('meta', where: 'key = ?', whereArgs: ['legacy']);
    if (rows.isEmpty) return 0;
    return rows.first['value'] as int;
  }

  Future<void> addLegacy(int amount) async {
    final db = await _db;
    final current = await legacyPoints();
    await db.insert(
      'meta',
      {'key': 'legacy', 'value': current + amount},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> spendLegacy(int amount) async {
    final db = await _db;
    final current = await legacyPoints();
    final next = (current - amount).clamp(0, 1000000).toInt();
    await db.insert(
      'meta',
      {'key': 'legacy', 'value': next},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> livesLived() async {
    final db = await _db;
    final result = await db.rawQuery('SELECT COUNT(*) AS c FROM lives');
    return Sqflite.firstIntValue(result) ?? 0;
  }
}
