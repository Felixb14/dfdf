import 'package:flutter/material.dart';
import 'package:songapp_superhero/features/favorites/application/add_favorite_use_case.dart';
import 'package:songapp_superhero/features/favorites/application/is_favorite_use_case.dart';
import 'package:songapp_superhero/features/favorites/application/remove_favorite_use_case.dart';
import 'package:songapp_superhero/features/songs/application/get_song_by_id_use_case.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class SongDetailViewModel extends ChangeNotifier {
  final GetSongByIdUseCase _getSongById;
  final IsFavoriteUseCase _checkFavorite;
  final AddFavoriteUseCase _addFavorite;
  final RemoveFavoriteUseCase _removeFavorite;

  Song? _song;
  bool _isFavorite = false;
  bool _isLoading = false;
  String? _errorMessage;

  Song? get song => _song;
  bool get isFavorite => _isFavorite;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  new({
    required this._getSongById,
    required this._checkFavorite,
    required this._addFavorite,
    required this._removeFavorite,
  });

  Future<void> loadSong(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _song = await _getSongById.execute(id);
      _isFavorite = await _checkFavorite.execute(id);
    } catch (e) {
      _errorMessage = 'No se pudo cargar la canción';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Marca o desmarca la cancion como favorita en la BD local.
  Future<void> toggleFavorite() async {
    final Song? current = _song;
    if (current == null) return;

    if (_isFavorite) {
      await _removeFavorite.execute(current.id);
    } else {
      await _addFavorite.execute(current);
    }
    _isFavorite = !_isFavorite;
    notifyListeners();
  }

  // Evita notificar si el usuario sale del detalle antes de que termine la carga.
  bool _disposed = false;

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
