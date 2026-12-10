import 'package:dart_basics/dart_basics.dart';
import 'package:dart_basics/result.dart';

mixin Watchable {
  int _viewCount = 0;
  int get viewCount => _viewCount;
  void watch() {
    _viewCount++;
  }
}

class RatingStats {
  final List<int> ratings;
  RatingStats(this.ratings);
  double? get average => averageRatingOrNull(ratings);
}

abstract interface class JsonEncodable {
  Map<String, Object?> toJson();
}

abstract class MediaItem {
  final int id;
  final String title;

  MediaItem({required this.id, required this.title});

  String get label;

  String get describe;
}

class Movie extends MediaItem with Watchable implements JsonEncodable {
  final String? overview;
  final String releaseYear;
  final int? runtime;
  final String? posterUrl;
  final RatingStats? ratingStats;

  Movie({
    required super.id,
    required super.title,
    required this.releaseYear,
    this.ratingStats,
    this.overview,
    this.runtime,
    this.posterUrl,
  });

  @override
  String get label => '$title ($releaseYear)';

  @override
  String get describe => 'Movie: $title, released in $releaseYear';

  @override
  bool operator ==(Object other) {
    return other is Movie && other.id == id;
  }

  @override
  int get hashCode => Object.hash(id, id);

  static String requireString(Map<String, Object?> json, String key) {
    final value = json[key];

    if (value is! String) {
      throw MovieParseException(key);
    }

    return value;
  }

  static int requireInt(Map<String, Object?> json, String key) {
    final value = json[key];

    if (value is! int) {
      throw MovieParseException(key);
    }

    return value;
  }

  static Result<Movie> parseMovie(Map<String, Object?> json) {
    try {
      return Result.success(Movie.fromJson(json));
    } on MovieParseException catch (e) {
      return Result.failure('$e');
    }
  }

  factory Movie.fromJson(Map<String, Object?> json) {
    final ratingsJson = json['ratings'] as List<Object?>?;
    return Movie(
      id: requireInt(json, 'id'),
      title: requireString(json, 'title'),
      overview: json['overview'] as String?,
      releaseYear: requireString(json, 'releaseYear'),
      runtime: json['runtime'] as int?,
      posterUrl: json['posterUrl'] as String?,
      ratingStats: ratingsJson == null
          ? null
          : RatingStats([for (final r in ratingsJson) r as int]),
    );
  }

  @override
  Map<String, Object?> toJson() {
    return {
      'id': id,
      'title': title,
      'releaseYear': releaseYear,
      'overview': overview,
      'runtime': runtime,
      'posterUrl': posterUrl,
      'ratings': ratingStats?.ratings,
    };
  }
}

class Series extends MediaItem with Watchable {
  final int season;
  Series({required super.id, required super.title, required this.season});

  @override
  String get label => '$title - Season $season';

  @override
  String get describe => 'Season $season of $title';
}

class MovieParseException implements Exception {
  final String field;
  MovieParseException(this.field);
  @override
  String toString() => 'MovieParseException: missing or invalid "$field"';
}
