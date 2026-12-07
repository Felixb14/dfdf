import 'package:flutter/material.dart';
import 'package:songapp_superhero/features/favorites/application/get_favorites_use_case.dart';
import 'package:songapp_superhero/features/favorites/application/remove_favorite_use_case.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class FavoritesViewModel extends ChangeNotifier {
  final GetFavoritesUseCase _getFavorites;
  final RemoveFavoriteUseCase _removeFavorite;

  List<Song> _favorites = [];
  bool _isLoading = false;

  List<Song> get favorites => _favorites;
  bool get isLoading => _isLoading;

  new({required this._getFavorites, required this._removeFavorite});

  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    try {
      _favorites = await _getFavorites.execute();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeFavorite(int id) async {
    await _removeFavorite.execute(id);
    // Se vuelve a leer la BD para reflejar la eliminacion al instante.
    _favorites = await _getFavorites.execute();
    notifyListeners();
  }
}
