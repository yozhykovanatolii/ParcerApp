import 'package:parcer_touch_tunes_app/feature/home/data/playlist_client.dart';

class PlaylistRepository {
  final PlaylistClient _playlistClient;

  PlaylistRepository(this._playlistClient);

  Future<void> parsePlaylistDataFromUrl(String url) async {
    await _playlistClient.parsePlaylistUrl(url);
  }
}
