# SongApp (estilo easysong-mobile-flutter)

Versión que sigue el estilo del repo **easysong**:

- `core/` contiene `app_database.dart`, `theme.dart` (clase `MaterialTheme`) y `di/dependency_injection.dart`.
- La base de datos se registra con `registerSingletonAsync<Database>` y en `main()` se espera con `await getIt.allReady()`.
- Hay **un solo `HomeViewModel`** (`registerLazySingleton`) que comparten las pestañas Canciones y Favoritos y el detalle. Por eso, cuando marcas un favorito, todas las pantallas se actualizan al instante.
- El estado vive en `HomeUiState` (inmutable, con `copyWith`).
- Favoritos usa un único caso de uso, `ToggleFavoriteUseCase`: si la canción ya es favorita la elimina y si no la guarda.
- Navegación con `Navigator` + `MaterialPageRoute`, animación `Hero` de la imagen hacia el detalle (`SliverAppBar`) y `NavigationBar` abajo.

```
lib/
├── main.dart
├── core/
│   ├── app_database.dart
│   ├── theme.dart
│   ├── di/dependency_injection.dart
│   └── widgets/song_image.dart
└── features/
    ├── onboarding/presentation/onboarding_page.dart
    ├── main/main_page.dart
    ├── songs/
    │   ├── domain/            song.dart, song_repository.dart
    │   ├── application/       get_songs_use_case.dart
    │   ├── infrastructure/    remote/song_api.dart, remote/song_dto.dart, song_repository_impl.dart
    │   └── presentation/      home_view_model.dart, home_ui_state.dart, songs_page.dart, song_card.dart, song_detail_page.dart
    └── favorites/
        ├── domain/            favorite_repository.dart
        ├── application/       get_favorites_use_case.dart, toggle_favorite_use_case.dart
        ├── infrastructure/    favorite_entity.dart, favorite_dao.dart, favorite_repository_impl.dart
        └── presentation/      favorites_page.dart, favorite_card.dart
```

```powershell
flutter pub get; flutter run
```
