import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;
import 'package:parcer_touch_tunes_app/feature/home/exceptions/data_not_found_exception.dart';

class PlaylistClient {
  final http.Client _client = http.Client();

  Future<void> parsePlaylistUrl(String url) async {
    final response = await _client.get(
      Uri.parse(url),
    );

    if (response.statusCode != 200) {
      throw DataNotFoundException(
        'Failed to load playlist: HTTP ${response.statusCode}',
      );
    }
    final document = html_parser.parse(response.body);
  }
}
