import 'package:songapp_easysong/core/app_database.dart';
import 'package:songapp_easysong/features/favorites/infrastructure/favorite_entity.dart';
import 'package:sqflite/sqflite.dart';

/// Acceso a la tabla "favorites" (equivalente a @Dao de Room).
class FavoriteDao {
  final Database database;

  const FavoriteDao({required this.database});

  Future<List<FavoriteEntity>> getFavorites() async {
    final List<Map<String, dynamic>> maps = await database.query(
      AppDatabase.favoritesTable,
      orderBy: 'title',
    );
    return maps.map((map) => FavoriteEntity.fromMap(map)).toList();
  }

  Future<void> insertFavorite(FavoriteEntity entity) async {
    await database.insert(
      AppDatabase.favoritesTable,
      entity.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteFavorite(int id) async {
    await database.delete(
      AppDatabase.favoritesTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
