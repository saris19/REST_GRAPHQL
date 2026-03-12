import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'movie_rest_screen.dart';
import 'movie_graphql_screen.dart';

class HomeController extends GetxController {
  var tabIndex = 0.obs;

  void changeTabIndex(int index) {
    tabIndex.value = index;
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Inicializamos el controlador de la Home
    final HomeController homeController = Get.put(HomeController());

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Películas & Cine Demo',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          elevation: 2,
          bottom: TabBar(
            onTap: homeController.changeTabIndex,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: const [
              Tab(icon: Icon(Icons.movie_filter_rounded), text: 'REST API'),
              Tab(
                icon: Icon(Icons.auto_awesome_motion_rounded),
                text: 'GraphQL API',
              ),
            ],
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFE50914),
                  Color(0xFFB81D24),
                ], // Estilo Netflix/Cine
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
          child: TabBarView(
            children: [MovieRestScreen(), MovieGraphqlScreen()],
          ),
        ),
      ),
    );
  }
}
