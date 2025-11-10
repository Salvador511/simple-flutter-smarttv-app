class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.synopsis,
    required this.posterUrl,
    required this.backdropUrl,
    required this.trailerUrl,
    required this.serviceIds,
  });

  final String id;
  final String title;
  final String synopsis;
  final String posterUrl;
  final String backdropUrl;
  final String trailerUrl;
  final List<String> serviceIds;

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as String,
      title: json['title'] as String,
      synopsis: json['synopsis'] as String,
      posterUrl: json['posterUrl'] as String,
      backdropUrl: json['backdropUrl'] as String,
      trailerUrl: json['trailerUrl'] as String,
      serviceIds: List<String>.from(json['services'] as List<dynamic>),
    );
  }
}

class MovieSection {
  const MovieSection({
    required this.id,
    required this.title,
    required this.movies,
  });

  final String id;
  final String title;
  final List<Movie> movies;

  factory MovieSection.fromJson(Map<String, dynamic> json) {
    return MovieSection(
      id: json['id'] as String,
      title: json['title'] as String,
      movies: (json['movies'] as List<dynamic>)
          .map((movie) => Movie.fromJson(movie as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}
