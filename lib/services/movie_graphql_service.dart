import 'package:graphql_flutter/graphql_flutter.dart';
import '../models/movie.dart';
import '../config/graphql_config.dart';

class MovieGraphqlService {
  final GraphQLClient _client = GraphQLConfig.clientToQuery();

  Future<List<Movie>> fetchTrendingMovies() async {
    const String query = r'''
      query GetTrendingMovies {
        movies {
          popular {
            id
            title
            posterPath: poster_path
            voteAverage: vote_average
          }
        }
      }
    ''';

    try {
      final QueryOptions options = QueryOptions(
        document: gql(query),
        fetchPolicy: FetchPolicy.networkOnly,
      );
      final QueryResult result = await _client.query(options);
      if (result.hasException) return _getFallbackMovies();
      final List<dynamic> results = result.data?['movies']['popular'] ?? [];
      return results.map((dynamic item) => Movie.fromJson(item)).toList();
    } catch (e) {
      return _getFallbackMovies();
    }
  }

  Future<Movie?> fetchMovieDetails(int id) async {
    final String query = r'''
      query GetMovieDetail($id: ID!) {
        movie(id: $id) {
          id
          title
          overview
          backdropPath: backdrop_path
          posterPath: poster_path
          releaseDate: release_date
          voteAverage: vote_average
          genres
          runtime
          budget
          revenue
          cast {
            name
            character
            profilePath: profile_path
          }
          reviews {
            author
            content
            rating
          }
        }
      }
    ''';

    try {
      final QueryOptions options = QueryOptions(
        document: gql(query),
        variables: {'id': id.toString()},
      );
      final QueryResult result = await _client.query(options);
      if (result.hasException || result.data?['movie'] == null) return null;
      return Movie.fromJson(result.data!['movie']);
    } catch (e) {
      return null;
    }
  }

  List<Movie> _getFallbackMovies() {
    return [
      Movie(
        id: 3,
        title: "Oppenheimer",
        overview:
            "Historia del físico J. Robert Oppenheimer y su papel en el desarrollo de la bomba atómica.",
        posterPath:
            "https://image.tmdb.org/t/p/w500/8Gxv8S7HaBn09S1fG2F7H2qXp.jpg",
        backdropPath:
            "https://image.tmdb.org/t/p/w1280/fm690V3I3uXp2fG2F7H2qXp.jpg",
        releaseDate: "2023-07-19",
        voteAverage: 8.1,
        genres: ["Drama", "Historia"],
        runtime: "3h 0m",
        director: "Christopher Nolan",
        cast: [
          CastMember(
            name: "Cillian Murphy",
            character: "J. Robert Oppenheimer",
            profilePath: "",
          ),
        ],
        budget: "\$100,000,000",
        revenue: "\$960,000,000",
        reviews: [
          MovieReview(
            author: "Crítico Pro",
            content: "Una obra maestra del cine moderno.",
            rating: 9.5,
          ),
        ],
      ),
    ];
  }
}
