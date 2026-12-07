import 'package:songapp_easysong/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';

class GetFavoritesUseCase {
  final FavoriteRepository repository;

  const GetFavoritesUseCase({required this.repository});

  Future<List<Song>> execute() async {
    return await repository.getFavorites();
  }
}
