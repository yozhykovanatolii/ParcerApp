import 'package:html/dom.dart';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;
import 'package:parcer_touch_tunes_app/feature/home/data/song_model.dart';
import 'package:parcer_touch_tunes_app/feature/home/exceptions/data_not_found_exception.dart';

class PlaylistClient {
  final http.Client _client = http.Client();

  Future<List<SongModel>> parsePlaylistUrl(String url) async {
    final response = await _client.get(
      Uri.parse(url),
    );

    if (response.statusCode != 200) {
      throw DataNotFoundException(
        'Failed to load playlist: HTTP ${response.statusCode}',
      );
    }
    final document = html_parser.parse(response.body);
    final songs = _parseSongs(document);
    return songs;
  }

  List<SongModel> _parseSongs(Document document) {
    final chartContainer = document.querySelector('.chart-container');
    final songRows = chartContainer?.querySelectorAll('.chart-row') ?? [];
    final songs = <SongModel>[];

    for (final row in songRows) {
      final title = row.querySelector('.song-name')?.text.trim();
      final artist = row.querySelector('.artist-name')?.text.trim();
      final imageUrl = row.querySelector('.artist-img')?.attributes['src'];

      if (title == null ||
          title.isEmpty ||
          artist == null ||
          artist.isEmpty ||
          imageUrl == null ||
          imageUrl.isEmpty) {
        continue;
      }

      songs.add(
        SongModel(
          title: title,
          artist: artist,
          imageUrl: imageUrl,
        ),
      );
    }
    return songs;
  }
}
