import 'package:flutter/material.dart';

class SongsListView extends StatelessWidget {
  const SongsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return const _SongTile();
      },
    );
  }
}

class _SongTile extends StatelessWidget {
  const _SongTile();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          'https://picsum.photos/300',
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
      title: const Text(
        'I Got Better',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: const Text(
        'Morgan Wallen',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
