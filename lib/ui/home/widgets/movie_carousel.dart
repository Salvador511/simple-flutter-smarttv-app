import 'package:flutter/material.dart';

import '../../../models/movie.dart';
import 'movie_card.dart';

class MovieCarousel extends StatelessWidget {
  const MovieCarousel({
    super.key,
    required this.section,
    required this.onMovieFocused,
    required this.onMovieSelected,
    this.autofocusFirst = false,
    this.showTitle = true,
  });

  final MovieSection section;
  final ValueChanged<Movie> onMovieFocused;
  final ValueChanged<Movie> onMovieSelected;
  final bool autofocusFirst;
  final bool showTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) ...[
          Text(
            section.title,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
        ],
        SizedBox(
          height: 260,
          child: FocusTraversalGroup(
            policy: OrderedTraversalPolicy(),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: section.movies.length,
              separatorBuilder: (_, __) => const SizedBox(width: 28),
              itemBuilder: (context, index) {
                final movie = section.movies[index];
                return MovieCard(
                  movie: movie,
                  onFocus: onMovieFocused,
                  onPressed: onMovieSelected,
                  autofocus: autofocusFirst && index == 0,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
