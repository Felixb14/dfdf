import 'package:songapp_superhero/features/songs/domain/song.dart';
import 'package:songapp_superhero/features/songs/domain/song_repository.dart';

class GetSongsUseCase {
  final SongRepository _repository;

  const new({required this._repository});

  Future<List<Song>> execute() async {
    return await _repository.getSongs();
  }
}
