import 'package:songapp_easysong/features/songs/domain/song.dart';

class HomeUiState {
  final List<Song> songs;
  final List<Song> favoriteSongs;
  final bool isLoading;
  final String? errorMessage;

  const HomeUiState({
    this.songs = const [],
    this.favoriteSongs = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  /// errorMessage no se copia: si no se envia, el error se limpia.
  HomeUiState copyWith({
    List<Song>? songs,
    List<Song>? favoriteSongs,
    bool? isLoading,
    String? errorMessage,
  }) {
    return HomeUiState(
      songs: songs ?? this.songs,
      favoriteSongs: favoriteSongs ?? this.favoriteSongs,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}
