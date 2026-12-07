import 'package:songapp_easysong/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';

/// Si la cancion ya es favorita la elimina; si no, la guarda.
class ToggleFavoriteUseCase {
  final FavoriteRepository repository;

  const ToggleFavoriteUseCase({required this.repository});

  Future<void> execute(Song song, bool isFavorite) {
    if (isFavorite) {
      return repository.removeFavorite(song.id);
    }
    return repository.addFavorite(song);
  }
}
