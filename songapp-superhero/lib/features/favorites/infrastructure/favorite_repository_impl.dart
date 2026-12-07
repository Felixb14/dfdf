import 'package:songapp_superhero/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_superhero/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:songapp_superhero/features/favorites/infrastructure/local/favorite_entity.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteDao _dao;

  const new({required this._dao});

  @override
  Future<List<Song>> getFavorites() async {
    final List<FavoriteEntity> entities = await _dao.getAllFavorites();
    return entities
        .map(
          (entity) => Song(
            id: entity.id,
            title: entity.title,
            artist: entity.artist,
            album: entity.album,
            image: entity.image,
            year: entity.year,
            duration: entity.duration,
            genre: entity.genre,
            rating: entity.rating,
          ),
        )
        .toList();
  }

  @override
  Future<bool> isFavorite(int id) async {
    return await _dao.existsFavorite(id);
  }

  @override
  Future<void> addFavorite(Song song) async {
    await _dao.insertFavorite(
      FavoriteEntity(
        id: song.id,
        title: song.title,
        artist: song.artist,
        album: song.album,
        image: song.image,
        year: song.year,
        duration: song.duration,
        genre: song.genre,
        rating: song.rating,
      ),
    );
  }

  @override
  Future<void> removeFavorite(int id) async {
    await _dao.deleteFavorite(id);
  }
}
