class MediaItem {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final DateTime? releaseDate;
  final double voteAverage;
  final List<int> genreIds;
  final String type; // 'movie' or 'tv'
  bool isInWatchlist;
  bool isWatched;

  MediaItem({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.releaseDate,
    required this.voteAverage,
    required this.genreIds,
    required this.type,
    this.isInWatchlist = false,
    this.isWatched = false,
  });

  String get posterUrl {
    if (posterPath == null) return '';
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  factory MediaItem.fromJson(Map<String, dynamic> json) {
    // Handle both TMDB API format (snake_case) and Firestore format (camelCase)
    final posterPathValue = json['posterPath'] ?? json['poster_path'];
    final releaseDateValue = json['releaseDate'] ?? json['release_date'];
    final firstAirDateValue = json['first_air_date'];
    final voteAverageValue = json['voteAverage'] ?? json['vote_average'];
    final genreIdsValue = json['genreIds'] ?? json['genre_ids'];
    final mediaTypeValue = json['media_type'];
    
    return MediaItem(
      id: json['id'],
      title: json['title'] ?? json['name'] ?? 'Unknown',
      overview: json['overview'] ?? '',
      posterPath: posterPathValue,
      releaseDate: releaseDateValue != null
          ? (releaseDateValue is String 
              ? DateTime.tryParse(releaseDateValue) 
              : null)
          : firstAirDateValue != null
              ? DateTime.tryParse(firstAirDateValue)
              : null,
      voteAverage: (voteAverageValue ?? 0.0).toDouble(),
      genreIds: List<int>.from(genreIdsValue ?? []),
      type: json['type'] ?? mediaTypeValue ?? (json['title'] != null ? 'movie' : 'tv'),
      isInWatchlist: json['isInWatchlist'] ?? false,
      isWatched: json['isWatched'] ?? false,
    );
  }
}