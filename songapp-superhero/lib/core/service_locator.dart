import 'package:get_it/get_it.dart';
import 'package:songapp_superhero/features/favorites/application/add_favorite_use_case.dart';
import 'package:songapp_superhero/features/favorites/application/get_favorites_use_case.dart';
import 'package:songapp_superhero/features/favorites/application/is_favorite_use_case.dart';
import 'package:songapp_superhero/features/favorites/application/remove_favorite_use_case.dart';
import 'package:songapp_superhero/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_superhero/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:songapp_superhero/features/favorites/infrastructure/local/app_database.dart';
import 'package:songapp_superhero/features/favorites/infrastructure/local/favorite_dao.dart';
import 'package:songapp_superhero/features/favorites/presentation/favorites_view_model.dart';
import 'package:songapp_superhero/features/songs/application/get_song_by_id_use_case.dart';
import 'package:songapp_superhero/features/songs/application/get_songs_use_case.dart';
import 'package:songapp_superhero/features/songs/domain/song_repository.dart';
import 'package:songapp_superhero/features/songs/infrastructure/remote/song_api.dart';
import 'package:songapp_superhero/features/songs/infrastructure/song_repository_impl.dart';
import 'package:songapp_superhero/features/songs/presentation/song_detail_view_model.dart';
import 'package:songapp_superhero/features/songs/presentation/songs_view_model.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // ---------- Songs (remoto) ----------
  getIt.registerLazySingleton<SongApi>(() => SongApi());

  getIt.registerLazySingleton<SongRepository>(
    () => SongRepositoryImpl(api: getIt<SongApi>()),
  );

  getIt.registerLazySingleton<GetSongsUseCase>(
    () => GetSongsUseCase(repository: getIt<SongRepository>()),
  );

  getIt.registerLazySingleton<GetSongByIdUseCase>(
    () => GetSongByIdUseCase(repository: getIt<SongRepository>()),
  );

  // ---------- Favorites (local) ----------
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(appDatabase: getIt<AppDatabase>()),
  );

  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );

  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );

  getIt.registerLazySingleton<IsFavoriteUseCase>(
    () => IsFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  getIt.registerLazySingleton<AddFavoriteUseCase>(
    () => AddFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  getIt.registerLazySingleton<RemoveFavoriteUseCase>(
    () => RemoveFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  // ---------- ViewModels: registerFactory = nueva instancia por pantalla ----------
  getIt.registerFactory<SongsViewModel>(
    () => SongsViewModel(getSongs: getIt<GetSongsUseCase>()),
  );

  getIt.registerFactory<SongDetailViewModel>(
    () => SongDetailViewModel(
      getSongById: getIt<GetSongByIdUseCase>(),
      checkFavorite: getIt<IsFavoriteUseCase>(),
      addFavorite: getIt<AddFavoriteUseCase>(),
      removeFavorite: getIt<RemoveFavoriteUseCase>(),
    ),
  );

  getIt.registerFactory<FavoritesViewModel>(
    () => FavoritesViewModel(
      getFavorites: getIt<GetFavoritesUseCase>(),
      removeFavorite: getIt<RemoveFavoriteUseCase>(),
    ),
  );
}
