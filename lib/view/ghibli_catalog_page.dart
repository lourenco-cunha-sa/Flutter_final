import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ghibli_catalog/view/film_card.dart';
import '../controller/film_controller.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class GhibliCataloguePage extends ConsumerWidget {
  const GhibliCataloguePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final films = ref.watch(filmControllerProvider);
    final controller = ref.read(filmControllerProvider.notifier);

    final filteredFilms = controller.filteredFilms;
    final favorites = controller.favorites;


    return Scaffold(
      appBar: AppBar(title: const Text("Studio Ghibli Catalogue")),
      body: films.isEmpty ?
          Center(
              child: ElevatedButton(
                onPressed: () {
                  controller.fetchFilms();
                },
                child: const Text("Load Films"),
              ),
            )
          :   SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      decoration: const InputDecoration(
                        labelText: "Search movies",
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        controller.updateSearch(value);
                      },
                    ),
                  ),
                  StaggeredGrid.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    children: List.generate(filteredFilms.length, (index) {
                      final film = filteredFilms[index];
                      return FilmCard(film: film, controller: controller);
                    }),
                  ),
                  const SizedBox(height: 20),
                  // Favorites section
                  if (favorites.isNotEmpty) ...[
                    const Text(
                      "Favorites",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    StaggeredGrid.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                      children: List.generate(favorites.length, (index) {
                        final film = favorites[index];
                        return FilmCard(film: film, controller: controller);
                      }),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}
