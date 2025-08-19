import 'package:flutter/material.dart';
import 'package:movies_starter/main.dart';
import 'package:movies_starter/screens/favorites_screen.dart';
import 'package:movies_starter/services/api_service.dart';
import 'package:movies_starter/widgets/movie_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {

  final ScrollController _scrollController = ScrollController();

  void loadMovies()async{
    await ApiService.fetchGenres();
    await ApiService.sendRequest(appBrain.currentPage);
  }

  @override
  void initState() {
    // loadMovies();
    _scrollController.addListener(() {
      print(_scrollController.position.pixels);
      if(_scrollController.position.pixels == _scrollController.position.maxScrollExtent){
        appBrain.currentPage += 1;
        ApiService.sendRequest(appBrain.currentPage);
      }
    });
    loadMovies();
    // ApiService.sendRequest();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        // backgroundColor: Colors.white,
        title: Text("Popular Movies"),
        centerTitle: false,
        actions: [
          IconButton(icon: Icon(Icons.favorite_border_outlined,),
           onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder:(context) => FavoritesScreen(),));
          },),
           IconButton(icon: Icon(
            appBrain.isDark.value ?
            Icons.dark_mode : Icons.light_mode
            ), onPressed: () async{
              appBrain.isDark.value = !appBrain.isDark.value;
              //Write new isDark value into presistent storage
              final SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.setBool("isDark", appBrain.isDark.value);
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
                  controller: _scrollController,
                  itemCount: appBrain.movies.value.length,
                  itemBuilder:(context, index) {
                    return MovieCard(
                      model: appBrain.movies.value[index],
                      );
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