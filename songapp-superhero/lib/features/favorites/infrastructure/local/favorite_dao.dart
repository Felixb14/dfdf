import 'package:sqflite/sqflite.dart';
import 'package:songapp_superhero/features/favorites/infrastructure/local/app_database.dart';
import 'package:songapp_superhero/features/favorites/infrastructure/local/favorite_entity.dart';

/// Operaciones sobre la tabla "favorites" (equivalente a @Dao de Room).
class FavoriteDao {
  final AppDatabase _appDatabase;

  const new({required this._appDatabase});

  Future<void> insertFavorite(FavoriteEntity favorite) async {
    final db = await _appDatabase.database;
    await db.insert(
      'favorites',
      favorite.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavorite(int id) async {
    final db = await _appDatabase.database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<FavoriteEntity>> getAllFavorites() async {
    final db = await _appDatabase.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      orderBy: 'title',
    );
    return maps.map((map) => FavoriteEntity.fromMap(map)).toList();
  }

  Future<bool> existsFavorite(int id) async {
    final db = await _appDatabase.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
    return maps.isNotEmpty;
  }
}
