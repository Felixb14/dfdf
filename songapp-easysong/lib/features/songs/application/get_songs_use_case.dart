import 'package:songapp_easysong/features/songs/domain/song.dart';
import 'package:songapp_easysong/features/songs/domain/song_repository.dart';

class GetSongsUseCase {
  final SongRepository repository;

  const GetSongsUseCase({required this.repository});

  Future<List<Song>> execute() async {
    return await repository.getSongs();
  }
}
