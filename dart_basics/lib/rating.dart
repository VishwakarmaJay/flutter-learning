class Rating {
  final int stars;
  final String user;
  const Rating({required this.stars, required this.user});

  @override
  bool operator ==(Object other) =>
      other is Rating && other.stars == stars && other.user == user;

  // @override
  // int get hashCode => Object.hash(stars, user);

  @override
  String toString() => 'Rating(stars: $stars, user: $user)';

  Rating copyWith({int? stars, String? user}) {
    return Rating(stars: stars ?? this.stars, user: user ?? this.user);
  }
}
