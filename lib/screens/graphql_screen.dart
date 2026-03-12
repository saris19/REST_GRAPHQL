import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/character_controller.dart';
import '../widgets/character_card.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/custom_search_field.dart';
import '../widgets/empty_state_view.dart';

class GraphqlScreen extends StatelessWidget {
  GraphqlScreen({super.key});

  final CharacterController controller = Get.put(CharacterController());
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomSearchField(
            controller: _searchController,
            onChanged: controller.filterCharacters,
            hintText: 'Buscar personajes...',
            onClear: () => controller.filterCharacters(''),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const LoadingView();
              }

              if (controller.errorMessage.isNotEmpty) {
                return ErrorView(
                  errorMessage: controller.errorMessage.value,
                  onRetry: controller.fetchCharacters,
                );
              }

              if (controller.filteredCharacters.isEmpty) {
                return const EmptyStateView(
                  message: 'No se encontraron personajes.',
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  _searchController.clear();
                  await controller.fetchCharacters();
                },
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 20),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.filteredCharacters.length,
                  itemBuilder: (context, index) {
                    return CharacterCard(
                      character: controller.filteredCharacters[index],
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
