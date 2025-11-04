import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_movie_finder/features/movie/presentation/providers/movie_providers.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// A search bar widget for searching movies with debounce functionality.
/// When the user types in the search bar, it waits for 500 milliseconds
/// of inactivity before triggering the search to avoid excessive API calls.
class MovieSearchBar extends HookConsumerWidget {
  const MovieSearchBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController();
    final debounceTimer = useRef<Timer?>(null);

    // Set up a listener on the text controller to handle debounced search
    useEffect(() {
      void listener() {
        // Cancel any existing timer
        if (debounceTimer.value?.isActive ?? false) {
          debounceTimer.value!.cancel();
        }

        // Start a new timer
        debounceTimer.value = Timer(const Duration(milliseconds: 500), () {
          // Trigger the search after the debounce period
          ref.read(movieSearchProvider.notifier).searchMovies(controller.text);
        });
      }

      // Attach the listener to the text controller
      controller.addListener(listener);

      // Clean up the listener and timer when the widget is disposed
      return () {
        controller.removeListener(listener);
        debounceTimer.value?.cancel();
      };
    }, []);

    // Build the search bar UI
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: 'Search for a movie...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30.0)),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        ),
      ),
    );
  }
}
