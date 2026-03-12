import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../models/post.dart';
import '../services/rest_service.dart';

/// Controlador GetX para manejar el estado reactivo de los Posts.
/// Sigue el patrón sugerido por el profesor:
/// - Uso de variables reactivas (.obs)
/// - Manejo de estados: isLoading, errorMessage, posts
class PostController extends GetxController {
  final RestService _restService = RestService();

  // Variables reactivas (Rx)
  // .obs las convierte en flujos que la UI (Obx) puede observar
  var posts = <Post>[].obs;
  var filteredPosts = <Post>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Carga inicial de datos al instanciar el controlador
    fetchPosts();
  }

  /// Método asíncrono para obtener posts desde el servicio REST.
  /// Implementa el flujo de datos: Carga -> Éxito/Error -> UI
  Future<void> fetchPosts() async {
    if (isLoading.value && posts.isNotEmpty) return;
    try {
      isLoading(true);
      errorMessage('');

      final result = await _restService.fetchPosts();

      if (result.isEmpty) {
        errorMessage('No hay posts disponibles.');
      } else {
        posts.assignAll(result);
        filteredPosts.assignAll(result);
      }
    } catch (e) {
      errorMessage('Error al conectar con el servidor.');
      debugPrint('Error en fetchPosts: $e');
    } finally {
      isLoading(false);
    }
  }

  /// Filtra la lista de posts basándose en un query de búsqueda.
  /// Actualiza filteredPosts, lo que provoca que Obx redibuje la UI.
  void filterPosts(String query) {
    if (query.isEmpty) {
      filteredPosts.assignAll(posts);
    } else {
      filteredPosts.assignAll(
        posts.where(
          (post) =>
              post.title.toLowerCase().contains(query.toLowerCase()) ||
              post.body.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }
}
