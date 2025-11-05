import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie_details.dart';
import 'package:flutter_movie_finder/features/movie/presentation/widgets/movie_poster_image.dart';

/// A widget that displays the movie poster image.
/// It constrains the size and maintains aspect ratio.
/// If the image URL is null, a placeholder is shown.
class Poster extends StatelessWidget {
  const Poster({super.key, this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 600.0, maxWidth: 400.0),
      child: AspectRatio(
        aspectRatio: 2 / 3,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.0),
          child: MoviePosterImage(imageUrl: imageUrl),
        ),
      ),
    );
  }
}

/// A widget that displays meta information about the movie, such as year and rating.
class MediaMetaInfo extends StatelessWidget {
  const MediaMetaInfo({super.key, required this.movie});

  final MovieDetails movie;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        if (movie.year != null) ...[
          Icon(
            Icons.calendar_today_outlined,
            size: 16,
            color: colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
          Text(movie.year.toString(), style: textTheme.bodyLarge),
          const SizedBox(width: 16),
        ],
        if (movie.rating != null) ...[
          const Icon(Icons.star_rate_rounded, size: 20, color: Colors.amber),
          const SizedBox(width: 4),
          Text(
            movie.rating!.toStringAsFixed(1),
            style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ],
      ],
    );
  }
}

/// A widget that displays a list of items as chips.
/// If the list is empty, nothing is displayed.
class ChipList extends StatelessWidget {
  const ChipList({super.key, required this.items, this.isCompact = false});

  final List<String> items;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8.0,
          runSpacing: 4.0,
          children: items.map((item) {
            return Chip(
              label: Text(item),
              backgroundColor: colorScheme.secondaryContainer,
              labelStyle: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSecondaryContainer,
              ),
              visualDensity: isCompact
                  ? VisualDensity.compact
                  : VisualDensity.standard,
            );
          }).toList(),
        ),
      ],
    );
  }
}

/// A widget that displays the plot summary of the movie.
/// If the description is null, a default message is shown.
class PlotSummary extends StatelessWidget {
  const PlotSummary({super.key, this.description});

  final String? description;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Plot Summary',
          style: textTheme.titleLarge?.copyWith(
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(height: 8),
        Text(description ?? 'No plot available.', style: textTheme.bodyLarge),
      ],
    );
  }
}

/// A widget that displays a list of people associated with the movie,
/// such as directors or actors. If the list is empty, nothing is displayed.
class PersonList extends StatelessWidget {
  const PersonList({super.key, required this.baseTitle, required this.names});

  final String baseTitle;
  final List<String> names;

  @override
  Widget build(BuildContext context) {
    if (names.isEmpty) return const SizedBox.shrink();
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final title = names.length > 1 ? '${baseTitle}s' : baseTitle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.titleLarge?.copyWith(color: colorScheme.primary),
        ),
        const SizedBox(height: 8),
        ...names.map(
          (name) => Padding(
            padding: const EdgeInsets.only(bottom: 4.0),
            child: Text(
              name,
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
