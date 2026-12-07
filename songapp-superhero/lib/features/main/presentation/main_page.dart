import 'package:flutter/material.dart';
import 'package:songapp_superhero/core/service_locator.dart';
import 'package:songapp_superhero/features/favorites/presentation/favorites_page.dart';
import 'package:songapp_superhero/features/favorites/presentation/favorites_view_model.dart';
import 'package:songapp_superhero/features/songs/presentation/songs_page.dart';
import 'package:songapp_superhero/features/songs/presentation/songs_view_model.dart';

class MainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage>
    with SingleTickerProviderStateMixin {
  final SongsViewModel _songsViewModel = getIt<SongsViewModel>();
  final FavoritesViewModel _favoritesViewModel = getIt<FavoritesViewModel>();

  // initialIndex 0 = pestana Canciones seleccionada al entrar
  late final TabController _tabController = TabController(
    length: 2,
    vsync: this,
  );

  @override
  void initState() {
    super.initState();
    _songsViewModel.loadSongs();
    _favoritesViewModel.loadFavorites();
    // Cada vez que se entra a Favoritos se recarga desde la BD local,
    // asi se ven los cambios hechos en el detalle.
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging && _tabController.index == 1) {
        _favoritesViewModel.loadFavorites();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _songsViewModel.dispose();
    _favoritesViewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SongApp'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.library_music), text: 'Canciones'),
            Tab(icon: Icon(Icons.favorite), text: 'Favoritos'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          SongsPage(viewModel: _songsViewModel),
          FavoritesPage(viewModel: _favoritesViewModel),
        ],
      ),
    );
  }
}
