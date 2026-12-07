import 'package:flutter_test/flutter_test.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';
import 'package:songapp_superhero/features/songs/infrastructure/remote/song_api.dart';
import 'package:songapp_superhero/features/songs/infrastructure/remote/song_dto.dart';
import 'package:songapp_superhero/features/songs/infrastructure/song_repository_impl.dart';

/// API falsa: devuelve datos fijos sin usar internet.
class FakeSongApi extends SongApi {
  final SongDto dto = SongDto.fromJson({
    'id': 2,
    'title': 'Shape of You',
    'artist': 'Ed Sheeran',
    'album': '÷',
    'year': 2017,
    'duration': 233,
    'genre': 'Pop',
    'rating': 4, // llega como int: debe convertirse a double
    'image': 'https://example.com/divide.png',
  });

  @override
  Future<List<SongDto>> getSongs() async => [dto];

  @override
  Future<SongDto> getSongById(int id) async => dto;
}

void main() {
  final SongRepositoryImpl repository = SongRepositoryImpl(api: FakeSongApi());

  test('getSongs convierte los DTO en canciones del dominio', () async {
    final List<Song> songs = await repository.getSongs();

    expect(songs.length, 1);
    expect(songs.first.title, 'Shape of You');
    expect(songs.first.rating, 4.0);
  });

  test('getSongById devuelve la cancion con todos sus datos', () async {
    final Song song = await repository.getSongById(2);

    expect(song.album, '÷');
    expect(song.year, 2017);
    expect(song.duration, 233);
    expect(song.genre, 'Pop');
  });
}
