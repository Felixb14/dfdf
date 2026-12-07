import 'package:flutter/material.dart';
import 'package:songapp_superhero/core/widgets/song_image.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class FavoriteCard extends StatelessWidget {
  final Song item;
  final void Function() onDelete;

  const new({super.key, required this.item, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Row(
          children: [
            SongImage(url: item.image, width: 96, height: 96),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(item.artist, style: textTheme.bodyMedium),
                    Text(
                      item.genre,
                      style: textTheme.labelMedium?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                      ),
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
      ),
    );
  }
}
