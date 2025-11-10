import 'package:flutter/material.dart';

import '../../data/content_repository.dart';
import '../../models/movie.dart';
import '../../models/service.dart';
import 'trailer_player_dialog.dart';
import 'widgets/detail/movie_detail_dialog.dart';
import 'widgets/movie_carousel.dart';
import 'widgets/service_chip_row.dart';
import '../shared/tv_scroll_behavior.dart';

class TVHomePage extends StatefulWidget {
  const TVHomePage({super.key});

  @override
  State<TVHomePage> createState() => _TVHomePageState();
}

class _TVHomePageState extends State<TVHomePage> {
  final ContentRepository _repository = const ContentRepository();

  ContentData? _content;
  Movie? _highlightedMovie;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadContent();
  }

  Future<void> _loadContent() async {
    try {
      final data = await _repository.loadContent();
      setState(() {
        _content = data;
        _highlightedMovie = data.sections.isNotEmpty && data.sections.first.movies.isNotEmpty
            ? data.sections.first.movies.first
            : null;
        _isLoading = false;
      });
    } catch (error) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'No pudimos cargar el contenido. Intenta nuevamente.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
          child: _buildBody(),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _errorMessage!,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _loadContent,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      );
    }

    final data = _content!;
    final sections = data.sections;
    final highlighted =
        _highlightedMovie ?? (sections.isNotEmpty && sections.first.movies.isNotEmpty ? sections.first.movies.first : null);
    final highlightedServices =
        highlighted != null ? _servicesForMovie(highlighted) : const <StreamingService>[];

      final listChildren = <Widget>[
        _HomeHeader(onReload: _loadContent),
        const SizedBox(height: 32),
      ];

    if (sections.isNotEmpty) {
      final primarySection = sections.first;
        listChildren
          ..add(
            Text(
              primarySection.title,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
          )
          ..add(const SizedBox(height: 16))
          ..add(
            MovieCarousel(
              section: primarySection,
              autofocusFirst: true,
              showTitle: false,
              onMovieFocused: (movie) => setState(() => _highlightedMovie = movie),
              onMovieSelected: _showDetails,
            ),
          )
          ..add(const SizedBox(height: 24));

        if (highlightedServices.isNotEmpty) {
          listChildren
            ..add(ServiceChipRow(services: highlightedServices))
            ..add(const SizedBox(height: 40));
        } else {
          listChildren.add(const SizedBox(height: 24));
        }
      }

      if (sections.length > 1) {
        for (var i = 1; i < sections.length; i++) {
          listChildren
            ..add(
              MovieCarousel(
                section: sections[i],
                onMovieFocused: (movie) => setState(() => _highlightedMovie = movie),
                onMovieSelected: _showDetails,
              ),
            )
            ..add(const SizedBox(height: 32));
        }
      }

      return ScrollConfiguration(
        behavior: const TVScrollBehavior(),
        child: ListView(children: listChildren),
      );
  }

  List<StreamingService> _servicesForMovie(Movie movie) {
    final services = _content?.services ?? {};
    return [
      for (final id in movie.serviceIds)
        if (services[id] != null) services[id]!,
    ];
  }

  void _playTrailer(Movie movie) {
    if (movie.trailerUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No hay tráiler disponible para esta película.')),
      );
      return;
    }

    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.85),
      builder: (_) => TrailerPlayerDialog(videoUrl: movie.trailerUrl, title: movie.title),
    );
  }

  void _showDetails(Movie movie) {
    final services = _servicesForMovie(movie);
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.85),
      builder: (dialogContext) => MovieDetailDialog(
        movie: movie,
        services: services,
        onPlayTrailer: () {
          Navigator.of(dialogContext).pop();
          _playTrailer(movie);
        },
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({
    required this.onReload,
  });

  final VoidCallback onReload;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.search, size: 20),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Text(
            'Tus mejores picks, de cada servicio',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
        IconButton(
          onPressed: onReload,
          icon: const Icon(Icons.menu_rounded, size: 28),
        ),
      ],
    );
  }
}
