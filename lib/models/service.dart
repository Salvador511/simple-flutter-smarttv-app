class StreamingService {
  const StreamingService({
    required this.id,
    required this.name,
    required this.logoUrl,
    required this.brandColor,
  });

  final String id;
  final String name;
  final String logoUrl;
  final int brandColor;

  factory StreamingService.fromJson(Map<String, dynamic> json) {
    final colorString = (json['brandColor'] as String).replaceFirst('#', '');
    return StreamingService(
      id: json['id'] as String,
      name: json['name'] as String,
      logoUrl: json['logoUrl'] as String,
      brandColor: int.parse(colorString, radix: 16) + 0xFF000000,
    );
  }
}
