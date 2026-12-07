class Song {
  final int id;
  final String title;
  final String artist;
  final String album;
  final String image;
  final int year;
  final int duration; // en segundos
  final String genre;
  final double rating;

  const Song({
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
}
