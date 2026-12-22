import 'package:bloc/bloc.dart';
import 'package:parcer_touch_tunes_app/feature/home/cubit/playlist_state.dart';

class PlaylistCubit extends Cubit<PlaylistState> {
  PlaylistCubit() : super(PlaylistState.initial());

  Future<void> parsePlaylist(String playlistUrl) async {
    final url = playlistUrl.trim();
    if (url.isEmpty) return;
    emit(
      state.copyWith(
        status: PlaylistStatus.loading,
        clearErrorMessage: true,
      ),
    );
  }
}
