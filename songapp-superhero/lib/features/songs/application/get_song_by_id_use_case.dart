import 'package:songapp_superhero/features/songs/domain/song.dart';
import 'package:songapp_superhero/features/songs/domain/song_repository.dart';

class GetSongByIdUseCase {
  final SongRepository _repository;

  const new({required this._repository});

  Future<Song> execute(int id) async {
    return await _repository.getSongById(id);
  }
}
