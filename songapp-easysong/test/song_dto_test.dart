import 'package:flutter_test/flutter_test.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';
import 'package:songapp_easysong/features/songs/infrastructure/remote/song_dto.dart';

void main() {
  test('SongDto.fromJson mapea el JSON de la API al dominio', () {
    final Map<String, dynamic> json = {
      'id': 1,
      'title': 'Bohemian Rhapsody',
      'artist': 'Queen',
      'album': 'A Night at the Opera',
      'year': 1975,
      'duration': 355,
      'genre': 'Rock',
      'rating': 5, // llega como int: debe convertirse a double
      'image': 'https://example.com/image.jpg',
    };

    final Song song = SongDto.fromJson(json).toDomain();

    expect(song.id, 1);
    expect(song.title, 'Bohemian Rhapsody');
    expect(song.album, 'A Night at the Opera');
    expect(song.duration, 355);
    expect(song.rating, 5.0);
  });
}
