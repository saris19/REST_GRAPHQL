import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../models/movie.dart';
import '../services/movie_rest_service.dart';

class MovieRestController extends GetxController {
  final MovieRestService _movieService = MovieRestService();

  var movies = <Movie>[].obs;
  var filteredMovies = <Movie>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMovies();
  }

  Future<void> fetchMovies() async {
    try {
      isLoading(true);
      errorMessage('');
      final result = await _movieService.fetchMovies();
      movies.assignAll(result);
      filteredMovies.assignAll(result);
    } catch (e) {
      errorMessage('Error al cargar películas REST.');
      debugPrint('Error fetchMovies: $e');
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
