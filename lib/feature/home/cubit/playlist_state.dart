import 'package:parcer_touch_tunes_app/feature/home/data/song_model.dart';

enum PlaylistStatus {
  initial,
  loading,
  success,
  failure,
}

class PlaylistState {
  final PlaylistStatus status;
  final List<SongModel> songs;
  final String? errorMessage;

  PlaylistState({
    required this.status,
    required this.songs,
    this.errorMessage,
  });

  factory PlaylistState.initial() {
    return PlaylistState(
      status: PlaylistStatus.initial,
      songs: [],
    );
  }

  PlaylistState copyWith({
    PlaylistStatus? status,
    String? errorMessage,
    List<SongModel>? songs,
    bool clearErrorMessage = false,
  }) {
    return PlaylistState(
      status: status ?? this.status,
      songs: songs ?? this.songs,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
