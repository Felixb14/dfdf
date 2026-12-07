import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// Base de datos local (equivalente a Room en Android).
class AppDatabase {
  static const String favoritesTable = 'favorites';

  Future<Database>? _database;

  Future<Database> get database => _database ??= _openDatabase();

  Future<Database> _openDatabase() async {
    final String path = join(await getDatabasesPath(), 'songapp_db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $favoritesTable (
            id INTEGER PRIMARY KEY,
            title TEXT NOT NULL,
            artist TEXT NOT NULL,
            album TEXT NOT NULL,
            image TEXT NOT NULL,
            year INTEGER NOT NULL,
            duration INTEGER NOT NULL,
            genre TEXT NOT NULL,
            rating REAL NOT NULL
          )
        ''');
      },
    );
  }
}
