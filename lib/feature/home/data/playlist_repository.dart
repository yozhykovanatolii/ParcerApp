import 'package:parcer_touch_tunes_app/feature/home/data/playlist_client.dart';
import 'package:parcer_touch_tunes_app/feature/home/data/song_model.dart';

class PlaylistRepository {
  final PlaylistClient _playlistClient;

  PlaylistRepository(this._playlistClient);

  Future<List<SongModel>> parsePlaylistDataFromUrl(String url) async {
    return await _playlistClient.parsePlaylistUrl(url);
  }
}
