import 'package:songapp_superhero/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class AddFavoriteUseCase {
  final FavoriteRepository _repository;

  const new({required this._repository});

  Future<void> execute(Song song) async {
    await _repository.addFavorite(song);
  }
}
