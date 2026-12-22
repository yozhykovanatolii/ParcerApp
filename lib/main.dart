import 'package:flutter/material.dart';
import 'package:parcer_touch_tunes_app/dependencies.dart';
import 'package:parcer_touch_tunes_app/feature/home/view/home_page.dart';

void main() {
  Dependencies.setupDependencies();
  runApp(const ParcerApp());
}

class ParcerApp extends StatelessWidget {
  const ParcerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
