import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:parcer_touch_tunes_app/feature/home/cubit/playlist_cubit.dart';

class PlaylistUrlInput extends StatelessWidget {
  const PlaylistUrlInput({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.url,
      textInputAction: TextInputAction.done,
      onSubmitted: context.read<PlaylistCubit>().parsePlaylist,
      decoration: InputDecoration(
        hintText: 'Enter playlist URL',
        prefixIcon: const Icon(Icons.link),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
