import 'package:flutter/material.dart';
import 'theme/theme.dart';
import 'screens/feed_screen.dart';

void main() {
  runApp(const BibleSocialApp());
}

class BibleSocialApp extends StatelessWidget {
  const BibleSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bible Social',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const FeedScreen(),
    );
  }
}