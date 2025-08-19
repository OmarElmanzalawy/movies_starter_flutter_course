import 'package:flutter/widgets.dart';
import 'package:movies_starter/models/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppBrain {
  int currentPage = 1;
  ValueNotifier<List<MovieModel>> movies = ValueNotifier([]);
  ValueNotifier<bool> isDark = ValueNotifier(true);
  ValueNotifier<List<MovieModel>> favoriteMovies = ValueNotifier([]);
  Map<int,String> genresMap = {};

  Future<void> initialize()async{
    final prefs = await SharedPreferences.getInstance();
    isDark.value = prefs.getBool("isDark") ?? true;
  }

  void addToFavorite(MovieModel movie){
    //Modify list in place
    favoriteMovies.value.add(movie);
    // //Create a new list
    // favoriteMovies.value = [...favoriteMovies.value, movie];
  }

  void removeFromFavorites(MovieModel movie){
    favoriteMovies.value.remove(movie);
    // favoriteMovies.value = favoriteMovies.value.where((currentMovie) => movie.id != currentMovie.id ).toList();
  }

}