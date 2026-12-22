// ignore_for_file: public_member_api_docs, sort_constructors_first
class SongModel {
  final String title;
  final String artist;
  final String imageUrl;

  const SongModel({
    required this.title,
    required this.artist,
    required this.imageUrl,
  });

  @override
  String toString() =>
      'SongModel(title: $title, artist: $artist, imageUrl: $imageUrl)';
}
