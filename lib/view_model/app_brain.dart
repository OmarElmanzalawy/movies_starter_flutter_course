import 'package:flutter/widgets.dart';
import 'package:movies_starter/models/movie_model.dart';

class AppBrain {

  ValueNotifier<List<MovieModel>> movies = ValueNotifier([]);
  ValueNotifier<bool> isDark = ValueNotifier(true);

}