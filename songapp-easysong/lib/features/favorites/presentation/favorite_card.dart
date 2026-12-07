import 'package:flutter/material.dart';
import 'package:songapp_easysong/core/widgets/song_image.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';

class FavoriteCard extends StatelessWidget {
  const FavoriteCard({super.key, required this.song, required this.onDelete});

  final Song song;
  final void Function() onDelete;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          SongImage(url: song.image, width: 96, height: 96),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(song.artist, style: textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Chip(
                    label: Text(song.genre),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: 'Eliminar de favoritos',
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}
