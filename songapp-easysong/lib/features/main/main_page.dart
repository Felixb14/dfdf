import 'package:flutter/material.dart';
import 'package:songapp_easysong/core/di/dependency_injection.dart';
import 'package:songapp_easysong/features/favorites/presentation/favorites_page.dart';
import 'package:songapp_easysong/features/songs/presentation/home_view_model.dart';
import 'package:songapp_easysong/features/songs/presentation/songs_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // 0 = Canciones (seleccionada al entrar desde el onboarding)
  int selectedIndex = 0;

  late final List<Widget> pages = [
    SongsPage(viewModel: getIt<HomeViewModel>()),
    FavoritesPage(viewModel: getIt<HomeViewModel>()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SongApp')),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        destinations: const [
          NavigationDestination(
            selectedIcon: Icon(Icons.library_music),
            icon: Icon(Icons.library_music_outlined),
            label: 'Canciones',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.favorite),
            icon: Icon(Icons.favorite_outline),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}
