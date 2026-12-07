import 'package:songapp_easysong/features/songs/domain/song.dart';

/// Fila de la tabla "favorites" (equivalente a @Entity de Room).
class FavoriteEntity {
  final int id;
  final String title;
  final String artist;
  final String album;
  final String image;
  final int year;
  final int duration;
  final String genre;
  final double rating;

  const FavoriteEntity({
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

  factory FavoriteEntity.fromDomain(Song song) {
    return FavoriteEntity(
      id: song.id,
      title: song.title,
      artist: song.artist,
      album: song.album,
      image: song.image,
      year: song.year,
      duration: song.duration,
      genre: song.genre,
      rating: song.rating,
    );
  }

  factory FavoriteEntity.fromMap(Map<String, dynamic> map) {
    return FavoriteEntity(
      id: map['id'] as int,
      title: map['title'] as String,
      artist: map['artist'] as String,
      album: map['album'] as String,
      image: map['image'] as String,
      year: map['year'] as int,
      duration: map['duration'] as int,
      genre: map['genre'] as String,
      rating: (map['rating'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'image': image,
      'year': year,
      'duration': duration,
      'genre': genre,
      'rating': rating,
    };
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
