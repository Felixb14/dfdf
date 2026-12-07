import 'package:flutter/material.dart';
import 'package:songapp_superhero/core/service_locator.dart';
import 'package:songapp_superhero/core/widgets/song_image.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';
import 'package:songapp_superhero/features/songs/presentation/song_detail_view_model.dart';

class SongDetailPage extends StatefulWidget {
  final int songId;

  const new({super.key, required this.songId});

  @override
  State<SongDetailPage> createState() => _SongDetailPageState();
}

class _SongDetailPageState extends State<SongDetailPage> {
  final SongDetailViewModel _viewModel = getIt<SongDetailViewModel>();

  @override
  void initState() {
    super.initState();
    _viewModel.loadSong(widget.songId);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Future<void> _onToggleFavorite() async {
    await _viewModel.toggleFavorite();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            _viewModel.isFavorite
                ? 'Agregada a favoritos'
                : 'Eliminada de favoritos',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        final Song? song = _viewModel.song;
        final String? errorMessage = _viewModel.errorMessage;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Detalle'),
            actions: [
              if (song != null)
                // IconButton de Material 3 con estado seleccionado
                IconButton(
                  tooltip: 'Favorito',
                  isSelected: _viewModel.isFavorite,
                  icon: const Icon(Icons.favorite_outline),
                  selectedIcon: const Icon(Icons.favorite),
                  onPressed: _onToggleFavorite,
                ),
            ],
          ),
          body: _viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : errorMessage != null
              ? Center(child: Text(errorMessage))
              : song == null
              ? const SizedBox.shrink()
              : _SongDetailContent(song: song),
        );
      },
    );
  }
}

class _SongDetailContent extends StatelessWidget {
  final Song song;

  const _SongDetailContent({required this.song});

  /// 355 segundos -> "5:55"
  String _formatDuration(int seconds) {
    final int minutes = seconds ~/ 60;
    final String rest = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$rest';
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: AspectRatio(
            aspectRatio: 1,
            child: SongImage(url: song.image),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          song.title,
          style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(song.artist, style: textTheme.titleMedium),
        const SizedBox(height: 16),
        Card.outlined(
          child: Column(
            children: [
              _InfoRow(icon: Icons.album, label: 'Álbum', value: song.album),
              _InfoRow(
                icon: Icons.calendar_today,
                label: 'Año',
                value: song.year.toString(),
              ),
              _InfoRow(
                icon: Icons.timer,
                label: 'Duración',
                value: _formatDuration(song.duration),
              ),
              _InfoRow(icon: Icons.category, label: 'Género', value: song.genre),
              ListTile(
                leading: const Icon(Icons.star),
                title: const Text('Calificación'),
                trailing: _RatingStars(rating: song.rating),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      trailing: Text(value, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

class _RatingStars extends StatelessWidget {
  final double rating;

  const _RatingStars({required this.rating});

  IconData _iconFor(int position) {
    if (rating >= position) return Icons.star;
    if (rating >= position - 0.5) return Icons.star_half;
    return Icons.star_border;
  }

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 1; i <= 5; i++) Icon(_iconFor(i), size: 18, color: color),
        const SizedBox(width: 6),
        Text(rating.toStringAsFixed(1)),
      ],
    );
  }
}
