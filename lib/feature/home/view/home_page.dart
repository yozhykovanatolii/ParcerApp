import 'package:flutter/material.dart';
import 'package:parcer_touch_tunes_app/feature/home/widgets/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        minimum: EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 60,
        ),
        child: Column(
          children: [
            PlaylistUrlInput(),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
