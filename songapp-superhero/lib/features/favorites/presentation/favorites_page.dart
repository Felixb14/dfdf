import 'package:flutter/material.dart';
import 'package:songapp_superhero/features/favorites/presentation/favorite_card.dart';
import 'package:songapp_superhero/features/favorites/presentation/favorites_view_model.dart';
import 'package:songapp_superhero/features/songs/domain/song.dart';

class FavoritesPage extends StatelessWidget {
  final FavoritesViewModel _viewModel;

  const new({super.key, required this._viewModel});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, child) {
        final List<Song> favorites = _viewModel.favorites;

        if (_viewModel.isLoading && favorites.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (favorites.isEmpty) {
          return const Center(child: Text('Aún no tienes canciones favoritas'));
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final Song item = favorites[index];
            return FavoriteCard(
              item: item,
              onDelete: () {
                _viewModel.removeFavorite(item.id);
              },
            );
          },
        );
      },
    );
  }
}
