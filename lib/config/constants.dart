class AppConstants {
  // Usamos TMDB (The Movie Database) para REST (Necesita API Key, pero usaremos una alternativa pública para demo)
  // O usaremos una API de películas gratuita como 'The Movie Database' o similar.
  // Para que funcione sin API Keys complejas en el sandbox, usaré una fuente de JSON de películas confiable.
  static const String restBaseUrl =
      'https://raw.githubusercontent.com/sarayluciano/movie-api/main'; // Mock API
  static const String graphqlBaseUrl =
      'https://tmdb.apps.quintero.io/'; // Public GraphQL TMDB Proxy
}
