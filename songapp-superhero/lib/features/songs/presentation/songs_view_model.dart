import 'package:flutter/material.dart';
import 'package:songapp_superhero/features/songs/application/get_songs_use_case.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class SongsViewModel extends ChangeNotifier {
  final GetSongsUseCase _getSongs;

  List<Song> _songs = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Song> get songs => _songs;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  new({required this._getSongs});

  Future<void> loadSongs() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _songs = await _getSongs.execute();
    } catch (e) {
      _errorMessage = 'No se pudieron cargar las canciones';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
