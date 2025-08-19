import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:movies_starter/constants/api_constants.dart';
import 'package:movies_starter/main.dart';
import 'package:movies_starter/models/movie_model.dart';

class ApiService {

  static Future<void> sendRequest(int? page)async{

    final url = Uri.parse("https://api.themoviedb.org/3/movie/popular?language=en-US&page=$page");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${ApiConstants.apiKey}"
      }
      );
    if (response.statusCode == 200){

      //json
      //json --> Map<String,dynamic> (deserialization)
      //Map --> List<MovieModel>

      final moviesMap = jsonDecode(response.body) as Map<String,dynamic>;
      final moviesList = moviesMap['results'] as List;

      final List<MovieModel> movieModels = moviesList.map((movie) => MovieModel.fromJson(movie)).toList();

      // appBrain.movies.value = movieModels;
      appBrain.movies.value = [...appBrain.movies.value,...movieModels];
      // appBrain.movies.value.addAll(movieModels);
      //[MovieModel,MovieModel,[MovieModel]]
      // print("movies: $moviesList");

    }
  }

  static Future<void> fetchGenres()async{
    final url = Uri.parse("https://api.themoviedb.org/3/genre/movie/list");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer ${ApiConstants.apiKey}"
      }
      );

      if(response.statusCode == 200){
        print(response.body);

        final mapResponse = jsonDecode(response.body) as Map<String,dynamic>;
        final genresList = mapResponse['genres'] as List;
        Map<int,String> genresMap = {};
        for(var genres in genresList){
          genresMap[genres['id']!] = genres['name']!;
          //{28: "Action"}
        }
        appBrain.genresMap = genresMap;
      }
  }

}