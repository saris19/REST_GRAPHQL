import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../models/movie.dart';
import '../services/movie_graphql_service.dart';

class MovieGraphqlController extends GetxController {
  final MovieGraphqlService _graphqlService = MovieGraphqlService();

  var movies = <Movie>[].obs;
  var filteredMovies = <Movie>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchTrendingMovies();
  }

  Future<void> fetchTrendingMovies() async {
    try {
      isLoading(true);
      errorMessage('');
      final result = await _graphqlService.fetchTrendingMovies();
      movies.assignAll(result);
      filteredMovies.assignAll(result);
    } catch (e) {
      errorMessage('Error al cargar películas GraphQL.');
      debugPrint('Error fetchTrendingMovies: $e');
    } finally {
      isLoading(false);
    }
  }

  void filterMovies(String query) {
    if (query.isEmpty) {
      filteredMovies.assignAll(movies);
    } else {
      filteredMovies.assignAll(
        movies.where((m) => m.title.toLowerCase().contains(query.toLowerCase())),
      );
    }
  }
}
