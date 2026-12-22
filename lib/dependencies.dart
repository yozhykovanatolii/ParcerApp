import 'package:get_it/get_it.dart';
import 'package:parcer_touch_tunes_app/feature/home/cubit/playlist_cubit.dart';

class Dependencies {
  static final _getIt = GetIt.instance;

  static void setupDependencies() {
    _getIt.registerFactory<PlaylistCubit>(
      () => PlaylistCubit(),
    );
  }
}
