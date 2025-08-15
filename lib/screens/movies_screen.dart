import 'package:flutter/material.dart';
import 'package:movies_starter/main.dart';
import 'package:movies_starter/services/api_service.dart';
import 'package:movies_starter/widgets/movie_card.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {

  void loadMovies()async{
    await ApiService.sendRequest();
  }

  @override
  void initState() {
    // loadMovies();
    loadMovies();
    // ApiService.sendRequest();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Colors.white,
        title: Text("Popular Movies"),
        centerTitle: false,
        actions: [
          IconButton(icon: Icon(Icons.favorite,), onPressed: () {
            
          },),
           IconButton(icon: Icon(
            appBrain.isDark.value ?
            Icons.dark_mode : Icons.light_mode
            ), onPressed: () {
              appBrain.isDark.value = !appBrain.isDark.value;
          },),
        ],
      ),
        body: Column(
          children: [
            Expanded(
              child: ValueListenableBuilder(
                valueListenable: appBrain.movies,
                builder:(context, value, child) {
                  return ListView.builder(
                  itemCount: appBrain.movies.value.length,
                  itemBuilder:(context, index) {
                    return MovieCard(model: appBrain.movies.value[index],);
                  },
                  );
                } 
              ),
            )
            
          ],
        ),
      );
  }
}

/*
mightyomar
Mnzalawy@22
*/