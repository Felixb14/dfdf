import 'package:songapp_superhero/features/favorites/domain/favorite_repository.dart';

class RemoveFavoriteUseCase {
  final FavoriteRepository _repository;

  const new({required this._repository});

  Future<void> execute(int id) async {
    await _repository.removeFavorite(id);
  }
}
