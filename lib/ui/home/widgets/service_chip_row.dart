import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../models/service.dart';

class ServiceChipRow extends StatelessWidget {
  const ServiceChipRow({
    super.key,
    required this.services,
  });

  final List<StreamingService> services;

  @override
  Widget build(BuildContext context) {
    if (services.isEmpty) {
      return const SizedBox.shrink();
    }

    return Row(
      children: [
        for (final service in services)
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _ServiceChip(service: service),
          ),
      ],
    );
  }
}

class _ServiceChip extends StatelessWidget {
  const _ServiceChip({
    required this.service,
  });

  final StreamingService service;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: Color(service.brandColor),
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: service.logoUrl,
              width: 48,
              height: 48,
              fit: BoxFit.contain,
              placeholder: (context, url) => const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 1.5),
              ),
              errorWidget: (context, url, error) {
                final trimmed = service.name.trim();
                final fallbackInitial =
                    trimmed.isEmpty ? '?' : trimmed.substring(0, 1).toUpperCase();
                return Text(
                  fallbackInitial,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(color: Colors.white),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: 80,
          child: Text(
            service.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
