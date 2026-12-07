import 'package:flutter/material.dart';
import 'package:songapp_easysong/features/favorites/presentation/favorite_card.dart';
import 'package:songapp_easysong/features/songs/domain/song.dart';
import 'package:songapp_easysong/features/songs/presentation/home_view_model.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key, required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, child) {
        final List<Song> favoriteSongs = viewModel.state.favoriteSongs;

        if (favoriteSongs.isEmpty) {
          return const Center(child: Text('Aún no tienes canciones favoritas'));
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: favoriteSongs.length,
          itemBuilder: (context, index) {
            final Song song = favoriteSongs[index];
            return FavoriteCard(
              song: song,
              onDelete: () {
                viewModel.toggleFavorite(song);
              },
            );
          },
        );
      },
    );
  }
}
