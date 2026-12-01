class Movie {
  final int id;
  final String title;
  final String? overview;
  final String releaseYear;
  final int? runtime;
  final String? posterUrl;

  Movie({
    required this.id,
    required this.title,
    required this.releaseYear,
    this.overview,
    this.runtime,
    this.posterUrl,
  });

  int _view = 0;

  void watch() {
    _view++;
  }

  String get label => '$title ($releaseYear)';

  int get view => _view;

  String get formattedRuntime {
    if (runtime == null) {
      return 'Unknown runtime';
    }

    final hours = (runtime ?? 0) ~/ 60;
    final minutes = (runtime ?? 0) % 60;

    return '${hours}h ${minutes}m';
  }

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] as int,
      title: json['title'] as String,
      overview: json['overview'] as String?,
      releaseYear:
          json['release_date']?.split('-')?.first ?? 'Unknown' as String?,
      runtime: json['runtime'] as int?,
      posterUrl: json['poster_path'] != null
          ? 'https://image.tmdb.org/t/p/w500${json['poster_path']}' as String?
          : null,
    );
  }
}
