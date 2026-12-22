import 'package:get_it/get_it.dart';
import 'package:parcer_touch_tunes_app/feature/home/cubit/playlist_cubit.dart';
import 'package:parcer_touch_tunes_app/feature/home/data/playlist_client.dart';
import 'package:parcer_touch_tunes_app/feature/home/data/playlist_repository.dart';

class Dependencies {
  static final _getIt = GetIt.instance;

  static void setupDependencies() {
    _getIt.registerSingleton<PlaylistClient>(PlaylistClient());
    _getIt.registerFactory<PlaylistRepository>(
      () => PlaylistRepository(_getIt<PlaylistClient>()),
    );
    _getIt.registerFactory<PlaylistCubit>(
      () => PlaylistCubit(_getIt<PlaylistRepository>()),
    );
  }
}
