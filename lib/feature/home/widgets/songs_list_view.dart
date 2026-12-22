import 'package:flutter/material.dart';
import 'package:parcer_touch_tunes_app/feature/home/data/song_model.dart';

class SongsListView extends StatelessWidget {
  final List<SongModel> songs;

  const SongsListView({
    super.key,
    required this.songs,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: songs.length,
      itemBuilder: (context, index) {
        return _SongTile(songs[index]);
      },
    );
  }
}

class _SongTile extends StatelessWidget {
  final SongModel song;

  const _SongTile(this.song);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          song.imageUrl,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) {
            return Container(
              width: 60,
              height: 60,
              color: Colors.grey.shade300,
              child: const Icon(
                Icons.music_note,
                size: 20,
              ),
            );
          },
        ),
      ),
      title: Text(
        song.title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        song.artist,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
