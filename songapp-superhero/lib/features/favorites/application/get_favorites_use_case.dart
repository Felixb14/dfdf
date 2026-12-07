import 'package:songapp_superhero/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class GetFavoritesUseCase {
  final FavoriteRepository _repository;

  const new({required this._repository});

  Future<List<Song>> execute() async {
    return await _repository.getFavorites();
  }
}
