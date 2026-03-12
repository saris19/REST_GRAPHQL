import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../models/character.dart';
import '../services/graphql_service.dart';

/// Controlador GetX para manejar el estado reactivo de personajes de GraphQL.
/// Integra la lógica de red con variables Rx para la UI.
class CharacterController extends GetxController {
  final GraphqlService _graphqlService = GraphqlService();

  // Variables reactivas que activan el widget Obx en la UI
  var characters = <Character>[].obs;
  var filteredCharacters = <Character>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Ejecución inicial al montar el controlador
    fetchCharacters();
  }

  /// Ejecuta el query de GraphQL y gestiona el flujo de estados reactivos.
  Future<void> fetchCharacters() async {
    if (isLoading.value && characters.isNotEmpty)
      return; // Evita peticiones duplicadas
    try {
      isLoading(true);
      errorMessage('');

      final result = await _graphqlService.fetchCharacters();

      if (result.isEmpty) {
        errorMessage('No se encontraron personajes en el servidor.');
      } else {
        characters.assignAll(result);
        filteredCharacters.assignAll(result);
      }
    } catch (e) {
      errorMessage('Error de conexión: Verifica tu internet.');
      debugPrint('Error en fetchCharacters: $e');
    } finally {
      isLoading(false);
    }
  }

  /// Filtrado local de personajes.
  /// Se usa para búsquedas instantáneas sin nuevas peticiones a red.
  void filterCharacters(String query) {
    if (query.isEmpty) {
      filteredCharacters.assignAll(characters);
    } else {
      filteredCharacters.assignAll(
        characters.where(
          (character) =>
              character.name.toLowerCase().contains(query.toLowerCase()) ||
              character.species.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }
}
