import 'package:bloc/bloc.dart';
import 'package:parcer_touch_tunes_app/feature/home/cubit/playlist_state.dart';
import 'package:parcer_touch_tunes_app/feature/home/data/playlist_repository.dart';

class PlaylistCubit extends Cubit<PlaylistState> {
  final PlaylistRepository _playlistRepository;

  PlaylistCubit(this._playlistRepository) : super(PlaylistState.initial());

  Future<void> parsePlaylist(String playlistUrl) async {
    final url = playlistUrl.trim();
    if (url.isEmpty) return;
    emit(
      state.copyWith(
        status: PlaylistStatus.loading,
        clearErrorMessage: true,
      ),
    );
    await _playlistRepository.parsePlaylistDataFromUrl(url);
  }
}
