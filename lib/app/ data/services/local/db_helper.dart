import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;


  String toPercent(dynamic value) {
    if (value is num) {
      return "${(value * 100).round()}%";
    }
    return "0%";
  }


  static Future<Database> get db async {
    _db ??= await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'career_app.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE facts(
            id TEXT PRIMARY KEY,
            name TEXT,
            question TEXT,
            description TEXT,
            category TEXT
          )
        ''');

        await db.execute('''
          CREATE TABLE history(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            created_at TEXT,
            result_json TEXT
          )
        ''');
      },
    );
  }
}
