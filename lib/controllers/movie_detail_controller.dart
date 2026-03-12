import 'package:get/get.dart';
import '../models/movie.dart';
import '../services/movie_graphql_service.dart';

class MovieDetailController extends GetxController {
  final MovieGraphqlService _graphqlService = MovieGraphqlService();

  var movie = Rxn<Movie>();
  var isLoading = true.obs;

  void loadMovieDetails(int id, Movie initialData) {
    movie.value = initialData; // Datos básicos desde REST
    fetchFullDetailsFromGraphQL(id);
  }

  Future<void> fetchFullDetailsFromGraphQL(int id) async {
    try {
      isLoading(true);
      // Petición GraphQL para el contenido interno
      final detailedMovie = await _graphqlService.fetchMovieDetails(id);
      if (detailedMovie != null) {
        movie.value = detailedMovie;
      }
    } finally {
      isLoading(false);
    }
  }
}
