import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie.dart';

class MovieRestService {
  final String _url =
      'https://raw.githubusercontent.com/sarayluciano/movie-api/main/movies_v3.json';

  Future<List<Movie>> fetchMovies() async {
    try {
      final response = await http.get(Uri.parse(_url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final List<dynamic> results = data['results'];
        return results.map((item) => Movie.fromJson(item)).toList();
      } else {
        return _getFallbackMovies();
      }
    } catch (e) {
      return _getFallbackMovies();
    }
  }

  List<Movie> _getFallbackMovies() {
    return [
      Movie(
        id: 1,
        title: "Duna: Parte Dos",
        overview:
            "Paul Atreides se une a Chani y los Fremen mientras busca venganza contra los conspiradores que destruyeron a su familia.",
        posterPath:
            "https://image.tmdb.org/t/p/w500/8u0axpSjbt7hYH9Yv9XGvYpXp.jpg",
        backdropPath:
            "https://image.tmdb.org/t/p/w1280/xOMo8NETs0vnHUaOGU19QI93biL.jpg",
        releaseDate: "2024-02-27",
        voteAverage: 8.3,
        genres: ["Ciencia ficción", "Aventura"],
        runtime: "2h 46m",
        director: "Denis Villeneuve",
        cast: [],
      ),
      Movie(
        id: 2,
        title: "Inside Out 2",
        overview:
            "Riley entra en la adolescencia y nuevas emociones aparecen en su cuartel general.",
        posterPath:
            "https://image.tmdb.org/t/p/w500/vpnVM917Sls2urvM6pXm4DYIDpf.jpg",
        backdropPath:
            "https://image.tmdb.org/t/p/w1280/st8IB9S94nS1fG2F7H2qXp.jpg",
        releaseDate: "2024-06-12",
        voteAverage: 7.6,
        genres: ["Animación", "Familia"],
        runtime: "1h 36m",
        director: "Kelsey Mann",
        cast: [],
      ),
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
        cast: [],
      ),
      Movie(
        id: 5,
        title: "Spider-Man: Across the Spider-Verse",
        overview: "Miles Morales es catapultado a través del Multiverso.",
        posterPath:
            "https://image.tmdb.org/t/p/w500/8VtbiS994nS1fG2F7H2qXp.jpg",
        backdropPath:
            "https://image.tmdb.org/t/p/w1280/fm690V3I3uXp2fG2F7H2qXp.jpg",
        releaseDate: "2023-05-31",
        voteAverage: 8.4,
        genres: ["Animación", "Acción"],
        runtime: "2h 20m",
        director: "Joaquim Dos Santos",
        cast: [],
      ),
    ];
  }
}
