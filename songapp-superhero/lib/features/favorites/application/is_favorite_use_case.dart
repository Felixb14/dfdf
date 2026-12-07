import 'package:songapp_superhero/features/favorites/domain/favorite_repository.dart';

class IsFavoriteUseCase {
  final FavoriteRepository _repository;

  const new({required this._repository});

  Future<bool> execute(int id) async {
    return await _repository.isFavorite(id);
  }
}
