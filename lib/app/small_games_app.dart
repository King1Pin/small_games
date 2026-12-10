import 'package:flutter/material.dart';

import '../features/home/presentation/home_screen.dart';
import '../shared/theme/app_theme.dart';

class SmallGamesApp extends StatelessWidget {
  const SmallGamesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Small Games',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
