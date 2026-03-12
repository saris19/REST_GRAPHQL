import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/post_controller.dart';
import '../widgets/post_card.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/custom_search_field.dart';
import '../widgets/empty_state_view.dart';

class RestScreen extends StatelessWidget {
  RestScreen({super.key});

  final PostController controller = Get.put(PostController());
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          CustomSearchField(
            controller: _searchController,
            onChanged: controller.filterPosts,
            hintText: 'Buscar posts...',
            onClear: () => controller.filterPosts(''),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const LoadingView();
              }

              if (controller.errorMessage.isNotEmpty) {
                return ErrorView(
                  errorMessage: controller.errorMessage.value,
                  onRetry: controller.fetchPosts,
                );
              }

              if (controller.filteredPosts.isEmpty) {
                return const EmptyStateView(
                  message: 'No se encontraron posts.',
                );
              }

              return RefreshIndicator(
                onRefresh: () async {
                  _searchController.clear();
                  await controller.fetchPosts();
                },
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 20),
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: controller.filteredPosts.length,
                  itemBuilder: (context, index) {
                    return PostCard(post: controller.filteredPosts[index]);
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
