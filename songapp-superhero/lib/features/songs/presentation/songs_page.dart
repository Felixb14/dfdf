import 'package:flutter/material.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';
import 'package:songapp_superhero/features/songs/presentation/song_card.dart';
import 'package:songapp_superhero/features/songs/presentation/song_detail_page.dart';
import 'package:songapp_superhero/features/songs/presentation/songs_view_model.dart';

class SongsPage extends StatelessWidget {
  final SongsViewModel _viewModel;

  const new({super.key, required this._viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        final List<Song> songs = _viewModel.songs;
        final bool isLoading = _viewModel.isLoading;
        final String? errorMessage = _viewModel.errorMessage;

        if (isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (errorMessage != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 16,
              children: [
                Text(errorMessage),
                FilledButton(
                  onPressed: _viewModel.loadSongs,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: songs.length,
          itemBuilder: (context, index) {
            final Song item = songs[index];
            return SongCard(
              item: item,
              onTap: () {
                // Solo se envia el id: el detalle consulta GET /songs/{id}
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SongDetailPage(songId: item.id),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
