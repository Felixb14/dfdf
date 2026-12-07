import 'package:songapp_easysong/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_easysong/features/favorites/infrastructure/favorite_dao.dart';
import 'package:songapp_easysong/features/favorites/infrastructure/favorite_entity.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao dao;

  const FavoriteRepositoryImpl({required this.dao});

  @override
  Future<List<Song>> getFavorites() async {
    final List<FavoriteEntity> entities = await dao.getFavorites();
    return entities.map((entity) => entity.toDomain()).toList();
  }

  @override
  Future<void> addFavorite(Song song) async {
    await dao.insertFavorite(FavoriteEntity.fromDomain(song));
  }

  @override
  Future<void> removeFavorite(int id) async {
    await dao.deleteFavorite(id);
  }
}
