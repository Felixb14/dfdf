import 'package:get_it/get_it.dart';
import 'package:songapp_easysong/core/app_database.dart';
import 'package:songapp_easysong/features/favorites/application/get_favorites_use_case.dart';
import 'package:songapp_easysong/features/favorites/application/toggle_favorite_use_case.dart';
import 'package:songapp_easysong/features/favorites/domain/favorite_repository.dart';
import 'package:songapp_easysong/features/favorites/infrastructure/favorite_dao.dart';
import 'package:songapp_easysong/features/favorites/infrastructure/favorite_repository_impl.dart';
import 'package:songapp_easysong/features/songs/application/get_songs_use_case.dart';
import 'package:songapp_easysong/features/songs/domain/song_repository.dart';
import 'package:songapp_easysong/features/songs/infrastructure/remote/song_api.dart';
import 'package:songapp_easysong/features/songs/infrastructure/song_repository_impl.dart';
import 'package:songapp_easysong/features/songs/presentation/home_view_model.dart';
import 'package:sqflite/sqflite.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Local
  getIt.registerLazySingleton<AppDatabase>(() => AppDatabase());

  getIt.registerSingletonAsync<Database>(
    () async => await getIt<AppDatabase>().database,
  );

  getIt.registerLazySingleton<FavoriteDao>(
    () => FavoriteDao(database: getIt<Database>()),
  );

  getIt.registerLazySingleton<FavoriteRepository>(
    () => FavoriteRepositoryImpl(dao: getIt<FavoriteDao>()),
  );

  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(repository: getIt<FavoriteRepository>()),
  );

  getIt.registerLazySingleton<ToggleFavoriteUseCase>(
    () => ToggleFavoriteUseCase(repository: getIt<FavoriteRepository>()),
  );

  // Remote
  getIt.registerLazySingleton<SongApi>(() => SongApi());

  getIt.registerLazySingleton<SongRepository>(
    () => SongRepositoryImpl(api: getIt<SongApi>()),
  );

  getIt.registerLazySingleton<GetSongsUseCase>(
    () => GetSongsUseCase(repository: getIt<SongRepository>()),
  );

  // Presentation: un solo ViewModel compartido por las pestanas y el detalle,
  // asi el estado de favoritos se actualiza al instante en todas las pantallas.
  getIt.registerLazySingleton<HomeViewModel>(
    () => HomeViewModel(
      getSongsUseCase: getIt<GetSongsUseCase>(),
      getFavoritesUseCase: getIt<GetFavoritesUseCase>(),
      toggleFavoriteUseCase: getIt<ToggleFavoriteUseCase>(),
    ),
  );
}
