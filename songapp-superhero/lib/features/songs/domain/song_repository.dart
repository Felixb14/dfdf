import 'package:songapp_superhero/features/songs/domain/song.dart';

abstract class SongRepository {
  Future<List<Song>> getSongs();

  Future<Song> getSongById(int id);
}
