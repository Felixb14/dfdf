# SongApp (estilo superhero)

Versión que sigue el estilo del repo **superhero**:

- `core/service_locator.dart` registra los servicios con `registerLazySingleton` y los **ViewModels con `registerFactory`**, así cada pantalla recibe una instancia nueva.
- Los campos son privados (`final SongApi _api;`) y se inicializan con `const new({required this._api});`. Desde fuera el parámetro se llama sin guion bajo: `SongRepositoryImpl(api: ...)`.
- Cada ViewModel tiene campos privados y getters (`_songs` con `get songs`, `_isLoading` con `get isLoading`) y carga los datos con `try / catch / finally`.
- La BD local está en `infrastructure/local/`: `app_database.dart`, `favorite_entity.dart` y `favorite_dao.dart`. El DAO recibe `AppDatabase` y espera la BD de forma perezosa con `await _appDatabase.database`.
- El repositorio convierte DTO/Entity → dominio (como `HeroRepositoryImpl`).
- El detalle recibe solo el `songId` y llama a **`GET /songs/{id}`** con su propio `SongDetailViewModel`.
- La pantalla principal usa `TabBar` + `TabBarView`. Cada vez que se abre la pestaña Favoritos, la lista se recarga desde la BD.

```
lib/
├── main.dart
├── core/
│   ├── service_locator.dart
│   └── widgets/song_image.dart
└── features/
    ├── onboarding/presentation/onboarding_page.dart
    ├── main/presentation/main_page.dart
    ├── songs/
    │   ├── domain/            song.dart, song_repository.dart
    │   ├── application/       get_songs_use_case.dart, get_song_by_id_use_case.dart
    │   ├── infrastructure/    remote/song_api.dart, remote/song_dto.dart, song_repository_impl.dart
    │   └── presentation/      songs_view_model.dart, songs_page.dart, song_card.dart,
    │                          song_detail_view_model.dart, song_detail_page.dart
    └── favorites/
        ├── domain/            favorite_repository.dart
        ├── application/       get_favorites, is_favorite, add_favorite, remove_favorite (use cases)
        ├── infrastructure/    local/app_database.dart, local/favorite_entity.dart, local/favorite_dao.dart,
        │                      favorite_repository_impl.dart
        └── presentation/      favorites_view_model.dart, favorites_page.dart, favorite_card.dart
```

```powershell
flutter pub get; flutter run
```
