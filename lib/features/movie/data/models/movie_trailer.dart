class MovieVideosResponse {
  final int id;
  final List<MovieVideo> results;

  MovieVideosResponse({
    required this.id,
    required this.results,
  });

  factory MovieVideosResponse.fromJson(Map<String, dynamic> json) {
    return MovieVideosResponse(
      id: json['id'] as int,
      results: (json['results'] as List)
          .map((e) => MovieVideo.fromJson(e))
          .toList(),
    );
  }
}

class MovieVideo {
  final String id;
  final String key;
  final String site;
  final String type;
  final String name;
  final bool official;
  final DateTime publishedAt;

  MovieVideo({
    required this.id,
    required this.key,
    required this.site,
    required this.type,
    required this.name,
    required this.official,
    required this.publishedAt,
  });

  factory MovieVideo.fromJson(Map<String, dynamic> json) {
    return MovieVideo(
      id: json['id'] as String,
      key: json['key'] as String,
      site: json['site'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      official: json['official'] ?? false,
      publishedAt: DateTime.parse(json['published_at']),
    );
  }
}
