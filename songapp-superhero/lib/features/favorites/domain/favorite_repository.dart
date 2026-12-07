import 'package:songapp_superhero/features/songs/domain/song.dart';

abstract class FavoriteRepository {
  Future<List<Song>> getFavorites();

  Future<bool> isFavorite(int id);

  Future<void> addFavorite(Song song);

  Future<void> removeFavorite(int id);
}
