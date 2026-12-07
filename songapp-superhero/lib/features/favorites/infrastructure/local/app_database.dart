import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Base de datos local (equivalente a @Database de Room).
class AppDatabase {
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), 'songapp.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favorites (
            id INTEGER PRIMARY KEY,
            title TEXT,
            artist TEXT,
            album TEXT,
            image TEXT,
            year INTEGER,
            duration INTEGER,
            genre TEXT,
            rating REAL
          )
        ''');
      },
    );
  }
}
