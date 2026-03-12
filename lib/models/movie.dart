class Movie {
  final int id;
  final String title;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final String releaseDate;
  final double voteAverage;
  final List<String> genres;
  final String runtime;
  final String director;
  final List<CastMember> cast;

  final String budget;
  final String revenue;
  final List<MovieReview> reviews;

  Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.releaseDate,
    required this.voteAverage,
    required this.genres,
    required this.runtime,
    required this.director,
    required this.cast,
    this.budget = 'Desconocido',
    this.revenue = 'Desconocido',
    this.reviews = const [],
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? 'Sin título',
      overview: json['overview'] ?? 'No hay descripción disponible.',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      releaseDate:
          json['release_date'] ?? json['first_air_date'] ?? 'Desconocida',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      genres: List<String>.from(json['genres'] ?? []),
      runtime: json['runtime'] ?? 'N/A',
      director: json['director'] ?? 'Desconocido',
      cast:
          (json['cast'] as List?)
              ?.map((c) => CastMember.fromJson(c))
              .toList() ??
          [],
      budget: json['budget'] ?? 'Desconocido',
      revenue: json['revenue'] ?? 'Desconocido',
      reviews:
          (json['reviews'] as List?)
              ?.map((r) => MovieReview.fromJson(r))
              .toList() ??
          [],
    );
  }

  String get fullPosterUrl => posterPath.startsWith('http')
      ? posterPath
      : 'https://image.tmdb.org/t/p/w500$posterPath';

  String get fullBackdropUrl => backdropPath.startsWith('http')
      ? backdropPath
      : 'https://image.tmdb.org/t/p/w1280$backdropPath';
}

class CastMember {
  final String name;
  final String character;
  final String profilePath;

  CastMember({
    required this.name,
    required this.character,
    required this.profilePath,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) {
    return CastMember(
      name: json['name'] ?? '',
      character: json['character'] ?? '',
      profilePath: json['profile_path'] ?? '',
    );
  }

  String get fullProfileUrl => profilePath.isEmpty
      ? 'https://www.pngitem.com/pimgs/m/146-1468479_my-profile-icon-blank-profile-picture-circle-hd.png'
      : 'https://image.tmdb.org/t/p/w185$profilePath';
}

class MovieReview {
  final String author;
  final String content;
  final double rating;

  MovieReview({
    required this.author,
    required this.content,
    required this.rating,
  });

  factory MovieReview.fromJson(Map<String, dynamic> json) {
    return MovieReview(
      author: json['author'] ?? 'Anónimo',
      content: json['content'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
