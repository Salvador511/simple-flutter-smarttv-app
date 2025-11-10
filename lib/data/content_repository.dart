import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/movie.dart';
import '../models/service.dart';

class ContentData {
  const ContentData({
    required this.sections,
    required this.services,
  });

  final List<MovieSection> sections;
  final Map<String, StreamingService> services;
}

class ContentRepository {
  const ContentRepository();

  Future<ContentData> loadContent() async {
    final moviesJson = jsonDecode(await rootBundle.loadString('assets/data/movies.json'))
        as Map<String, dynamic>;
    final sections = (moviesJson['sections'] as List<dynamic>)
        .map((section) => MovieSection.fromJson(section as Map<String, dynamic>))
        .toList(growable: false);

    final servicesJson =
        jsonDecode(await rootBundle.loadString('assets/data/services.json'))
            as Map<String, dynamic>;
    final servicesList = (servicesJson['services'] as List<dynamic>)
        .map((service) =>
            StreamingService.fromJson(service as Map<String, dynamic>))
        .toList(growable: false);

    final servicesMap = {
      for (final service in servicesList) service.id: service,
    };

    return ContentData(sections: sections, services: servicesMap);
  }
}
