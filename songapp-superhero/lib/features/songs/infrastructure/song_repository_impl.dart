import 'package:songapp_superhero/features/songs/domain/song.dart';
import 'package:songapp_superhero/features/songs/domain/song_repository.dart';
import 'package:songapp_superhero/features/songs/infrastructure/remote/song_api.dart';
import 'package:songapp_superhero/features/songs/infrastructure/remote/song_dto.dart';

class SongRepositoryImpl implements SongRepository {
  final SongApi _api;

  const new({required this._api});

  @override
  Future<List<Song>> getSongs() async {
    final List<SongDto> dtos = await _api.getSongs();
    return dtos.map(_toDomain).toList();
  }

  @override
  Future<Song> getSongById(int id) async {
    final SongDto dto = await _api.getSongById(id);
    return _toDomain(dto);
  }

  /// DTO (infraestructura) -> Song (dominio)
  Song _toDomain(SongDto dto) {
    return Song(
      id: dto.id,
      title: dto.title,
      artist: dto.artist,
      album: dto.album,
      image: dto.image,
      year: dto.year,
      duration: dto.duration,
      genre: dto.genre,
      rating: dto.rating,
    );
  }
}
