import 'package:flutter/material.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';
import 'package:songapp_easysong/features/songs/presentation/home_view_model.dart';
import 'package:songapp_easysong/features/songs/presentation/song_card.dart';
import 'package:songapp_easysong/features/songs/presentation/song_detail_page.dart';

class SongsPage extends StatelessWidget {
  const SongsPage({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        if (viewModel.state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final String? errorMessage = viewModel.state.errorMessage;
        if (errorMessage != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                Text(errorMessage),
                FilledButton(
                  onPressed: viewModel.loadSongs,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: viewModel.state.songs.length,
          itemBuilder: (context, index) {
            final Song song = viewModel.state.songs[index];
            return SongCard(
              song: song,
              isFavorite: viewModel.isFavorite(song.id),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SongDetailPage(song: song, viewModel: viewModel),
                  ),
                );
              },
              onToggleFavorite: () {
                viewModel.toggleFavorite(song);
              },
            );
          },
        );
      },
    );
  }
}
