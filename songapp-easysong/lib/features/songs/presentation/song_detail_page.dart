import 'package:flutter/material.dart';
import 'package:songapp_easysong/core/widgets/song_image.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';
import 'package:songapp_easysong/features/songs/presentation/home_view_model.dart';

class SongDetailPage extends StatelessWidget {
  const SongDetailPage({
    super.key,
    required this.song,
    required this.viewModel,
  });

  final Song song;
  final HomeViewModel viewModel;

  /// 355 segundos -> "5:55"
  String _formatDuration(int seconds) {
    final int minutes = seconds ~/ 60;
    final String rest = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            // Boton con fondo para que se vea sobre cualquier portada
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton.filledTonal(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: song.id,
                child: SongImage(url: song.image, width: double.infinity),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    song.title,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(song.artist, style: textTheme.titleMedium),
                  const SizedBox(height: 16),
                  Card(
                    child: Column(
                      children: [
                        _InfoTile(
                          icon: Icons.album,
                          label: 'Álbum',
                          value: song.album,
                        ),
                        _InfoTile(
                          icon: Icons.calendar_today,
                          label: 'Año',
                          value: song.year.toString(),
                        ),
                        _InfoTile(
                          icon: Icons.timer,
                          label: 'Duración',
                          value: _formatDuration(song.duration),
                        ),
                        _InfoTile(
                          icon: Icons.category,
                          label: 'Género',
                          value: song.genre,
                        ),
                        ListTile(
                          leading: const Icon(Icons.star),
                          title: const Text('Calificación'),
                          subtitle: _RatingStars(rating: song.rating),
                        ),
                      ],
                    ),
                  ),
                  // Espacio para que el FAB no tape el ultimo dato
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      // ListenableBuilder: el boton cambia apenas se marca/desmarca
      floatingActionButton: ListenableBuilder(
        listenable: viewModel,
        builder: (context, child) {
          final bool isFavorite = viewModel.isFavorite(song.id);
          return FloatingActionButton.extended(
            onPressed: () => viewModel.toggleFavorite(song),
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_outline),
            label: Text(isFavorite ? 'Quitar de favoritos' : 'Agregar a favoritos'),
          );
        },
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}

class _RatingStars extends StatelessWidget {
  const _RatingStars({required this.rating});

  final double rating;

  IconData _iconFor(int position) {
    if (rating >= position) return Icons.star;
    if (rating >= position - 0.5) return Icons.star_half;
    return Icons.star_border;
  }

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;
    return Row(
      children: [
        for (int i = 1; i <= 5; i++) Icon(_iconFor(i), size: 18, color: color),
        const SizedBox(width: 8),
        Text('${rating.toStringAsFixed(1)} / 5'),
      ],
    );
  }
}
