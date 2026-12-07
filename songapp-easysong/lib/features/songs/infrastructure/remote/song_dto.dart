import 'package:songapp_easysong/features/songs/domain/song.dart';

/// Refleja el JSON de la API tal cual llega.
class SongDto {
  final int id;
  final String title;
  final String artist;
  final String album;
  final String image;
  final int year;
  final int duration;
  final String genre;
  final double rating;

  const SongDto({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.image,
    required this.year,
    required this.duration,
    required this.genre,
    required this.rating,
  });

  factory SongDto.fromJson(Map<String, dynamic> json) {
    return SongDto(
      id: json['id'] as int,
      title: json['title'] as String,
      artist: json['artist'] as String,
      album: json['album'] as String,
      image: json['image'] as String,
      year: json['year'] as int,
      duration: json['duration'] as int,
      genre: json['genre'] as String,
      // "rating" puede llegar como 5 (int) o 4.9 (double)
      rating: (json['rating'] as num).toDouble(),
    );
  }

  Song toDomain() {
    return Song(
      id: id,
      title: title,
      artist: artist,
      album: album,
      image: image,
      year: year,
      duration: duration,
      genre: genre,
      rating: rating,
    );
  }
}
