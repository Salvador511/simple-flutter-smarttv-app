import 'package:flutter/material.dart';

import '../../../../models/movie.dart';
import '../../../../models/service.dart';
import 'hero_banner.dart';

class MovieDetailDialog extends StatelessWidget {
  const MovieDetailDialog({
    super.key,
    required this.movie,
    required this.services,
    required this.onPlayTrailer,
  });

  final Movie movie;
  final List<StreamingService> services;
  final VoidCallback onPlayTrailer;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 96, vertical: 64),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            HeroBanner(
              movie: movie,
              services: services,
              onShowTrailer: onPlayTrailer,
            ),
            Positioned(
              top: 16,
              right: 16,
              child: FocusTraversalGroup(
                policy: OrderedTraversalPolicy(),
                child: IconButton(
                  autofocus: true,
                  onPressed: () => Navigator.of(context).pop(),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.black.withValues(alpha: 0.55),
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.close_rounded, size: 28),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
