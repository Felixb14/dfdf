import 'package:songapp_easysong/features/songs/domain/song.dart';
import 'package:songapp_easysong/features/songs/domain/song_repository.dart';
import 'package:songapp_easysong/features/songs/infrastructure/remote/song_api.dart';
import 'package:songapp_easysong/features/songs/infrastructure/remote/song_dto.dart';

class SongRepositoryImpl implements SongRepository {
  final SongApi api;

  const SongRepositoryImpl({required this.api});

  @override
  Future<List<Song>> getSongs() async {
    final List<SongDto> dtos = await api.getSongs();
    return dtos.map((dto) => dto.toDomain()).toList();
  }
}
