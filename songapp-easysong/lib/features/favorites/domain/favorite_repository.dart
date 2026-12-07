import 'package:songapp_easysong/features/songs/domain/song.dart';

abstract class FavoriteRepository {
  Future<List<Song>> getFavorites();

  Future<void> addFavorite(Song song);

  Future<void> removeFavorite(int id);
}
