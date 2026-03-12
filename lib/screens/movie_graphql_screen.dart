import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/movie_graphql_controller.dart';
import '../widgets/movie_card.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/custom_search_field.dart';
import '../widgets/empty_state_view.dart';

class MovieGraphqlScreen extends StatelessWidget {
  MovieGraphqlScreen({super.key});

  final MovieGraphqlController controller = Get.put(MovieGraphqlController());
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: CustomSearchField(
              controller: _searchController,
              onChanged: controller.filterMovies,
              hintText: 'Buscar películas...',
              onClear: () => controller.filterMovies(''),
            ),
          ),
          Obx(() {
            if (controller.isLoading.value && controller.movies.isEmpty) {
              return const SliverFillRemaining(child: LoadingView());
            }

            if (controller.errorMessage.isNotEmpty) {
              return SliverFillRemaining(
                child: ErrorView(
                  errorMessage: controller.errorMessage.value,
                  onRetry: controller.fetchTrendingMovies,
                ),
              );
            }

            if (controller.filteredMovies.isEmpty) {
              return const SliverFillRemaining(
                child: EmptyStateView(message: 'No se encontraron películas.'),
              );
            }

            return SliverPadding(
              padding: const EdgeInsets.only(bottom: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  return MovieCard(movie: controller.filteredMovies[index]);
                }, childCount: controller.filteredMovies.length),
              ),
            );
          }),
        ],
      ),
    );
  }
}
