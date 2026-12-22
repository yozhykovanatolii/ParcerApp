import 'package:flutter/material.dart';
import 'package:parcer_touch_tunes_app/feature/home/widgets/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 60,
        ),
        child: Column(
          children: [
            const PlaylistUrlInput(),
            const SizedBox(height: 30),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TouchTunes Frontline Chart',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Country may top the chart, but don’t count out rock, rap, and pop just yet. These are the best performing songs on our network coast to coast. Check out more about our Frontline Chart in an editorial feature on Billboard.com under Chart Beat.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Songs',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  const Expanded(
                    child: SongsListView(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
