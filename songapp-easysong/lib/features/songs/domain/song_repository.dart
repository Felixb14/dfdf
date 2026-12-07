import 'package:songapp_easysong/features/songs/domain/song.dart';

abstract class SongRepository {
  Future<List<Song>> getSongs();
}
