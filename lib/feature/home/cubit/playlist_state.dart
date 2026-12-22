enum PlaylistStatus {
  initial,
  loading,
  success,
  failure,
}

class PlaylistState {
  final PlaylistStatus status;
  final String? errorMessage;

  PlaylistState({
    required this.status,
    this.errorMessage,
  });

  factory PlaylistState.initial() {
    return PlaylistState(
      status: PlaylistStatus.initial,
    );
  }

  PlaylistState copyWith({
    PlaylistStatus? status,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return PlaylistState(
      status: status ?? this.status,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
