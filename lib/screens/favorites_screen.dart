import 'package:flutter/material.dart';
import 'package:movies_starter/main.dart';
import 'package:movies_starter/widgets/movie_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorite Movies"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: appBrain.favoriteMovies.value.length,
              itemBuilder:(context, index) {
                return MovieCard(
                  model: appBrain.favoriteMovies.value[index],
                  );
              },
              ),
          )
        ],
      ),
    );
  }
}