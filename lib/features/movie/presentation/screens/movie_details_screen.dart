import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_providers.dart';
import 'package:flutter_movie_finder/features/movie/presentation/widgets/movie_details_components.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// A screen that displays detailed information about a specific movie,
/// including poster, title, year, rating, genres, plot summary, directors, and stars
/// in a responsive layout.
///
/// Takes a [movieId] as a parameter to fetch the movie details.
class MovieDetailsScreen extends ConsumerWidget {
  static const double _wideBreakpoint = 700.0;

  const MovieDetailsScreen({super.key, required this.movieId});

  final String movieId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final movieDetailsState = ref.watch(movieDetailsDataProvider(movieId));
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return movieDetailsState.when(
      loading: () => Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, stack) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Failed to load movie details:\n$error',
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge?.copyWith(color: colorScheme.error),
            ),
          ),
        ),
      ),
      data: (movie) {
        return Scaffold(
          appBar: AppBar(),
          body: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > _wideBreakpoint) {
                return _WideLayout(movie: movie);
              } else {
                return _NarrowLayout(movie: movie);
              }
            },
          ),
        );
      },
    );
  }
}

/// A layout for wide screens that displays the poster and details side by side.
class _WideLayout extends StatelessWidget {
  const _WideLayout({required this.movie});

  final MovieDetails movie;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(flex: 2, child: Poster(imageUrl: movie.image)),
            const SizedBox(width: 24),
            Flexible(flex: 3, child: _AllDetailsColumn(movie: movie)),
          ],
        ),
      ),
    );
  }
}

/// A layout for narrow screens that stacks the poster above the details.
class _NarrowLayout extends StatelessWidget {
  static const EdgeInsets _padding = EdgeInsets.all(16.0);
  const _NarrowLayout({required this.movie});

  final MovieDetails movie;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: _padding,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  child: Poster(imageUrl: movie.image),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        movie.title,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      MediaMetaInfo(movie: movie),
                      const SizedBox(height: 24),
                      ChipList(items: movie.genres, isCompact: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: _padding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PlotSummary(description: movie.description),
                const SizedBox(height: 24),
                PersonList(baseTitle: 'Director', names: movie.directors),
                const SizedBox(height: 24),
                PersonList(baseTitle: 'Star', names: movie.stars),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A column that displays all movie details for wide layouts.
class _AllDetailsColumn extends StatelessWidget {
  const _AllDetailsColumn({required this.movie});

  final MovieDetails movie;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.title,
          style: Theme.of(
            context,
          ).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        MediaMetaInfo(movie: movie),
        const SizedBox(height: 20),
        ChipList(items: movie.genres),
        const Divider(height: 40),
        PlotSummary(description: movie.description),
        const SizedBox(height: 24),
        PersonList(baseTitle: 'Directors', names: movie.directors),
        const SizedBox(height: 24),
        PersonList(baseTitle: 'Star', names: movie.stars),
      ],
    );
  }
}
