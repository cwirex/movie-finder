import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/core/theme/app_theme.dart';
import 'package:flutter_movie_finder/features/movie/presentation/screens/movie_search_screen.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// The main entry point of the Movie Finder application.
/// - It runs the app within a [ProviderScope] for Riverpod.
void main() {
  runApp(const ProviderScope(child: MyApp()));
}

/// The root widget of the Movie Finder application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie Finder',
      theme: AppTheme.dark,
      home: const MovieSearchScreen(),
    );
  }
}
