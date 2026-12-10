// import 'package:dart_basics/dart_basics.dart' as dart_basics;

import 'package:dart_basics/movie.dart';
import 'package:dart_basics/rating.dart';
import 'package:dart_basics/result.dart';
import 'package:dart_basics/tag.dart';

void main(List<String> arguments) {
  // print('Hello');

  // for (var word = 'J'; word.length < 4; word = word + 'a') {
  //   print(word);
  // }

  // List<int> count = [];
  // for (int i = 1; i <= 1000; i++) {
  //   if (i % 7 == 0) {
  //     count.add(i);
  //   }
  // }

  // print(count);

  // print('Divisble by 7 :  ${dart_basics.divideBySeven().length}');
  // int total = 0;
  // for (int i = 1; i <= 20; i++) {
  //   total += i;
  // }
  // print('Total: $total');

  // print('ratingLabel: ${dart_basics.ratingLabel(4.8)}');
  // print('ratingLabel: ${dart_basics.ratingLabel(3.8)}');
  // print('ratingLabel: ${dart_basics.ratingLabel(0.0)}');

  // print('Star name : ${dart_basics.starName(2)}');
  // print('Star name : ${dart_basics.starName(7)}');

  // print('Total: ${dart_basics.validAverage([4, 0, 5, 9, 3, -1, 2])}');
  // print('Total: ${dart_basics.validAverage([0, 9, -1])}');
  // print('ratingLabel: ${dart_basics.ratingLabel(3.0)}');

  // print(dart_basics.formatMovie('Dune', year: 2021, rating: 4.5));
  // print(dart_basics.formatMovie('Arrival', year: 2016));

  // print(dart_basics.keepWhere([3, 8, 1, 6, 9, 2], (rating) => rating >= 4));
  // print(dart_basics.keepWhere([3, 8, 1, 6, 9, 2], (rating) => rating % 2 == 1));

  // var duneCounter = dart_basics.makeViewCounter();
  // var arrivalCounter = dart_basics.makeViewCounter();

  // duneCounter();
  // duneCounter();
  // duneCounter();

  // arrivalCounter();

  // print(duneCounter());
  // print(arrivalCounter());\

  // final movieRatings = {
  //   'Dune': [5, 4, 5],
  //   'Arrival': [4, 4],
  //   'Cats': <int>[],
  //   'Tenet': [3, 2, 4],
  // };

  // var ratings = dart_basics.averagesByMovie(movieRatings);

  // ratings.forEach((movie, ratings) {
  //   print('$movie : $ratings');
  // });

  // print(dart_basics.topMovies(ratings, 4));

  // print(dart_basics.uniqueGenres(['scifi', 'drama', 'scifi', 'war', 'drama']));

  // print(dart_basics.totalRatingsCount(movieRatings));

  // Build both collections BEFORE timing, so only the lookups are measured.
  // final dummy = List.generate(200000, (index) => index);
  // final dummySet = dummy.toSet();

  // // Look up values near the END of the list, so List.contains has to walk
  // // almost all 200,000 items each time (contains(5) stopped after 6).
  // const lookups = 2000;

  // final sw = Stopwatch()..start();
  // var listHits = 0;
  // for (var i = 0; i < lookups; i++) {
  //   if (dummy.contains(199999 - i)) listHits++;
  // }
  // sw.stop();
  // print('List.contains x$lookups: ${sw.elapsedMilliseconds} ms ($listHits found)');

  // sw.reset();
  // sw.start();
  // var setHits = 0;
  // for (var i = 0; i < lookups; i++) {
  //   if (dummySet.contains(199999 - i)) setHits++;
  // }
  // sw.stop();
  // print('Set.contains  x$lookups: ${sw.elapsedMilliseconds} ms ($setHits found)');

  // var r = [1, 2, 3].where((x) {
  //   print('check $x');
  //   return x > 1;
  // });
  // print('start');
  // print(r.length);

  // print(
  //   "${dart_basics.averageRatingOrNull([5, 4, 5])} ${dart_basics.ratingLabelFor(dart_basics.averageRatingOrNull([5, 4, 5]))}",
  // );
  // print(
  //   "${dart_basics.averageRatingOrNull([])} ${dart_basics.ratingLabelFor(dart_basics.averageRatingOrNull([]))}",
  // );

  // print(
  //   "${dart_basics.ratingCount(movieRatings, 'Dune')} ${dart_basics.ratingCount(movieRatings, 'Unknown')}",
  // );

  //   Movie dune = Movie(
  //     id: 1,
  //     title: 'Dune',
  //     releaseYear: '2021',
  //     overview: 'A science fiction film.',
  //     runtime: 155,
  //     posterUrl: 'https://image.tmdb.org/t/p/w500/dune_poster.jpg',
  //   );

  //   print('Movie: ${dune.label}');
  //   print('Runtime: ${dune.formattedRuntime}');
  //   dune.watch();
  //   dune.watch();
  //   dune.watch();
  //   print('Views: ${dune.view}');
  //   // print('Views: ${dune._view}');

  //   final fromApi = Movie.fromJson({
  //     'id': 1,
  //     'title': 'Dune',
  //     'overview': null,
  //     'releaseYear': '2021',
  //     'runtime': 155,
  //     'posterUrl': null,
  //   });
  //   print(fromApi.label);
  // }

  // List<MediaItem> mediaItems = [
  //   Movie(
  //     id: 1,
  //     title: 'Dune',
  //     releaseYear: '2021',
  //     overview: 'A science fiction film.',
  //     runtime: 155,
  //     posterUrl: 'https://image.tmdb.org/t/p/w500/dune_poster.jpg',
  //   ),
  //   Series(id: 2, title: 'Breaking Bad', season: 1),
  // ];

  // print('Media Items:');
  // for (var item in mediaItems) {
  //   print('${item.label} - ${item.describe}');
  // }

  // final dune = Movie(
  //   id: 1,
  //   title: 'Dune',
  //   releaseYear: '2021',
  //   overview: 'A science fiction film.',
  //   runtime: 155,
  //   posterUrl: 'https://image.tmdb.org/t/p/w500/dune_poster.jpg',
  // );

  // dune.watch();
  // dune.watch();

  // print('Dune view count: ${dune.viewCount}');

  // final bad = Series(id: 2, title: 'Breaking Bad', season: 1);
  // bad.watch();
  // print('Breaking Bad view count: ${bad.viewCount}');

  // final avatar = Movie(
  //   id: 3,
  //   title: 'Avatar',
  //   releaseYear: '2009',
  //   overview: 'A science fiction film.',
  //   runtime: 162,
  //   posterUrl: 'https://image.tmdb.org/t/p/w500/avatar_poster.jpg',
  //   ratingStats: RatingStats([5, 4, 5]),
  // );

  // print('Avatar average rating: ${avatar.ratingStats?.average}');
  // print('Dune average rating: ${dune.ratingStats?.average}');

  // final text = jsonEncode(avatar.toJson());
  // print(text);
  // final back = Movie.fromJson(jsonDecode(text) as Map<String, Object?>);
  // print('${back.label} ${back.ratingStats?.average}');

  // Movie movie = Movie(
  //   id: 1,
  //   title: 'Dune',
  //   releaseYear: '2021',
  //   overview: 'A science fiction film.',
  //   runtime: 155,
  //   posterUrl: 'https://image.tmdb.org/t/p/w500/dune_poster.jpg',
  // );

  // // a
  // List<Movie> movies = [];
  // // movies.add('Dune');
  // // b

  // List<dynamic> anything = [movie];
  // // print(anything[0].titel);
  // // c
  // // T firstOr<T>(List<T> items, T fallback) =>
  // //     items.isEmpty ? fallback : items.first;
  // // firstOr<String>(['a'], 5);

  // T? firstWhereOrNull<T>(List<T> items, bool Function(T) test) {
  //   for (var item in items) {
  //     if (test(item)) return item;
  //   }
  //   return null;
  // }

  // final numbers = [3, 8, 1];
  // final greaterThan5 = firstWhereOrNull(numbers, (n) => n > 5);
  // final greaterThan10 = firstWhereOrNull(numbers, (n) => n > 10);

  // print('First number greater than 5: $greaterThan5'); // Output: 8
  // print('First number greater than 10: $greaterThan10'); // Output: null

  // // a bounded generic. Write List<String> labelsOf<T extends MediaItem>(List<T> items). Call it with a List<Movie> and with a List<Series>. Then delete extends MediaItem and paste the exact error.
  // List<String> labelsOf<T extends MediaItem>(List<T> items) {
  //   return items.map((item) => item.label).toList();
  // }

  // List<Movie> movieList = [
  //   Movie(
  //     id: 1,
  //     title: 'Dune',
  //     releaseYear: '2021',
  //     overview: 'A science fiction film.',
  //     runtime: 155,
  //     posterUrl: 'https://image.tmdb.org/t/p/w500/dune_poster.jpg',
  //   ),
  //   Movie(
  //     id: 2,
  //     title: 'Avatar',
  //     releaseYear: '2009',
  //     overview: 'A science fiction film.',
  //     runtime: 162,
  //     posterUrl: 'https://image.tmdb.org/t/p/w500/avatar_poster.jpg',
  //   ),
  // ];

  // print('Movie labels: ${labelsOf(movieList)}');

  // List<Series> seriesList = [
  //   Series(id: 1, title: 'Breaking Bad', season: 1),
  //   Series(id: 2, title: 'Game of Thrones', season: 1),
  // ];

  // print('Series labels: ${labelsOf(seriesList)}');

  // print([1, 2] == [1, 2]);
  // print(
  //   Movie(id: 1, title: 'Dune', releaseYear: '2021') ==
  //       Movie(id: 1, title: 'Dune', releaseYear: '2021'),
  // );
  // print(identical(const Tag('x'), const Tag('x')));

  //   two equal ratings → == is true
  // both added to a Set → length 1
  // Rating r1 = Rating(stars: 5, user: 'Alice');
  // Rating r2 = Rating(stars: 5, user: 'Alice');
  // print(r1 == r2);

  // Set<Rating> ratingsSet = {r1, r2};
  // print(ratingsSet.length);
  // Rating r3 = r1.copyWith(stars: 3);
  // print(r1);
  // print(r3);

  // Movie m1 = Movie(id: 1, title: 'Dune', releaseYear: '2021');
  // Movie m2 = Movie(id: 1, title: 'Dune: Part Two', releaseYear: '2023');
  // print(m1 == m2);
  // Set<Movie> moviesSet = {m1, m2};
  // print(moviesSet.length);

  // try {
  //   // a
  //   // int.parse('12x');
  //   // b
  //   // <String>[].first;
  //   // c
  //   // null as int;
  //   // d
  //   throw MovieParseException('title');
  // } on Exception catch (e) {
  //   print('EXCEPTION: $e');
  // } catch (e) {
  //   print('OTHER: $e');
  // }

  // try {
  //   final movie = Movie.fromJson({
  //     'id': 1,
  //     // 'title': 'Dune',
  //     'releaseYear': '2021',
  //   });
  //   print('Movie: ${movie.label}');
  // } on MovieParseException catch (e) {
  //   print('MovieParseException: $e');
  // }

  final movie = Movie.parseMovie({
    'id': 1,
    // 'title': 'Dune',
    'releaseYear': '2021',
  });

  print('Movie: ${movie.value?.label}');
}
