import 'package:flutter/material.dart';
import 'package:songapp_easysong/features/favorites/application/get_favorites_use_case.dart';
import 'package:songapp_easysong/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:songapp_easysong/features/songs/application/get_songs_use_case.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';
import 'package:songapp_easysong/features/songs/presentation/home_ui_state.dart';

class HomeViewModel extends ChangeNotifier {
  final GetSongsUseCase getSongsUseCase;
  final GetFavoritesUseCase getFavoritesUseCase;
  final ToggleFavoriteUseCase toggleFavoriteUseCase;

  HomeViewModel({
    required this.getSongsUseCase,
    required this.getFavoritesUseCase,
    required this.toggleFavoriteUseCase,
  }) {
    loadSongs();
    loadFavorites();
  }

  HomeUiState _state = const HomeUiState();
  HomeUiState get state => _state;

  /// Canciones desde la API.
  Future<void> loadSongs() async {
    _state = _state.copyWith(isLoading: true);
    notifyListeners();

    try {
      final List<Song> songs = await getSongsUseCase.execute();
      _state = _state.copyWith(songs: songs, isLoading: false);
    } catch (e) {
      _state = _state.copyWith(
        isLoading: false,
        errorMessage: 'No se pudieron cargar las canciones',
      );
    }
    notifyListeners();
  }

  /// Favoritas desde la base de datos local.
  Future<void> loadFavorites() async {
    final List<Song> favoriteSongs = await getFavoritesUseCase.execute();
    _state = _state.copyWith(
      favoriteSongs: favoriteSongs,
      errorMessage: _state.errorMessage,
    );
    notifyListeners();
  }

  bool isFavorite(int id) {
    return _state.favoriteSongs.any((song) => song.id == id);
  }

  Future<void> toggleFavorite(Song song) async {
    await toggleFavoriteUseCase.execute(song, isFavorite(song.id));
    // Se vuelve a leer la BD para que todas las pantallas se actualicen al instante.
    await loadFavorites();
  }
}
