import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/film.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

final filmControllerProvider = NotifierProvider<FilmController, List<Film>>(() {
  return FilmController();
});

class FilmController extends Notifier<List<Film>> {
  String _query = "";

  @override
  List<Film> build() {
    return [];
  }

  Future<void> fetchFilms() async {
    final response =
        await http.get(Uri.parse('https://ghibliapi.vercel.app/films'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      state = data.map((film) => Film.fromJson(film)).toList();
    }
  }


  void toggleFavorite(String id) {
    state = [
      for (final film in state)
        if (film.id == id)
          Film(
            id: film.id,
            title: film.title,
            image: film.image,
            isFavorite: !film.isFavorite,
          )
        else
          film
    ];
  }

  void updateSearch(String query) {
    _query = query;
    state = [...state];
  }

  /*
  Getters for filtered films and favorites
  Can be used in the UI to display filtered list and favorites
  Can be optimized further if needed (adding toLowercase for search, etc.)
  */
  List<Film> get filteredFilms {
    if (_query.isEmpty) return state;
    return state.where((film) => film.title.contains(_query)).toList();
  }

  // Get favorite films
  List<Film> get favorites => state.where((film) => film.isFavorite).toList();
}