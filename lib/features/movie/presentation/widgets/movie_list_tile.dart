import 'package:flutter/material.dart';
import 'package:flutter_movie_finder/features/movie/domain/entities/movie.dart';
import 'package:flutter_movie_finder/features/movie/presentation/widgets/movie_poster_image.dart';

/// A widget that displays a movie in a list tile format,
/// including poster image, title, year, description, and rating.
/// Tapping the tile can trigger an optional callback.
class MovieListTile extends StatelessWidget {
  static const imageHeight = 120.0;
  static const imageWidth = 80.0;
  final Movie movie;
  final VoidCallback? onTap;

  const MovieListTile({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: EdgeInsets.zero,
      color: colorScheme.surfaceContainerHighest,
      elevation: 2,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Image ---
              SizedBox(
                width: imageWidth,
                height: imageHeight,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: MoviePosterImage(
                    imageUrl: movie.image,
                    width: imageWidth,
                    height: imageHeight,
                  ),
                ),
              ),
              // --- Text Content ---
              Expanded(
                child: SizedBox(
                  height: imageHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 16,
                    ),
                    // Title, Year, Description
                    child: _buildTextContent(textTheme, colorScheme),
                  ),
                ),
              ),
              // --- Rating ---
              if (movie.rating != null)
                _buildMovieRating(textTheme, colorScheme),
            ],
          ),
        ),
      ),
    );
  }

  Column _buildMovieRating(TextTheme textTheme, ColorScheme colorScheme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Icon(Icons.star_rate_rounded, color: Colors.amber, size: 20),
        const SizedBox(height: 4),
        Text(
          movie.rating!.toStringAsFixed(1),
          style: textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
      ],
    );
  }

  Column _buildTextContent(TextTheme textTheme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // --- Top section (title + year) ---
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              movie.title,
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            if (movie.year != null)
              Text(
                movie.year.toString(),
                style: textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        // --- Bottom section (description) ---
        Text(
          movie.description ?? 'Tap for more details...',
          style: textTheme.bodySmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
