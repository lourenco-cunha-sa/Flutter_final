import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:ghibli_catalog/controller/film_controller.dart';
import 'package:ghibli_catalog/model/film.dart';

class FilmCard extends StatelessWidget {
  const FilmCard({
    super.key,
    required this.film,
    required this.controller,
  });

  final Film film;
  final FilmController controller;

  @override
  Widget build(BuildContext context) {
    return StaggeredGridTile.fit(
      crossAxisCellCount: 1,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            CachedNetworkImage(
              imageUrl: film.image,
              fit: BoxFit.cover,
              errorWidget: (context, _, _) { return Placeholder(); },
            ),
            Padding(
              padding: const EdgeInsets.all(4.0),
              child: Text(
                film.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            IconButton(
              icon: Icon(
                film.isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: Colors.red,
              ),
              onPressed: () {
                controller.toggleFavorite(film.id);
              },
            ),
          ],
        ),
      ),
    );
  }
}