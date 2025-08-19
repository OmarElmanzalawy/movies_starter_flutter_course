import 'package:flutter/material.dart';
import 'package:movies_starter/main.dart';
import 'package:movies_starter/models/movie_model.dart';
import 'package:movies_starter/screens/movie_details_screen.dart';
import 'package:movies_starter/widgets/category_capsule.dart';

class MovieCard extends StatefulWidget {
  const MovieCard({super.key,required this.model});

  final MovieModel model;

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder:(context) => MovieDetailsScreen(model: widget.model),)),
      child: Container(
        // color: Colors.red,
        padding: EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: 90,
                height: 130,
                child: Hero(
                  tag: "movieposter_${widget.model.id}",
                  child: Image.network("https://image.tmdb.org/t/p/w500${widget.model.posterPath}",fit: BoxFit.cover,)),
              ),
            ),
            const SizedBox(width: 12,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                   widget.model.originalTitle ?? "Placeholder",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600
                    ),
                  ),
                  const SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(Icons.star,
                      color: Colors.yellow,
                      ),
                      const SizedBox(width: 4,),
                      Text("${widget.model.voteAverage?.toStringAsFixed(1) ?? "N/A"}/10")
                    ], 
                  ),
                  const SizedBox(height: 12,),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: widget.model.genreIds?.map((genreId) => CategoryCapsule(title: appBrain.genresMap[genreId]!)).toList() ?? []
                  ),
                  const SizedBox(height: 10,),
                  Row(
                    children: [
                      Icon(Icons.schedule,color: Colors.teal,),
                      const SizedBox(width: 4,),
                      Text(widget.model.releaseDate ?? "N/A",style: TextStyle(color: Theme.of(context).colorScheme.onSurface),),
                      Spacer(),
                      IconButton(onPressed: (){
                        if(appBrain.favoriteMovies.value.contains(widget.model)){
                          appBrain.removeFromFavorites(widget.model);
                        }else{
                          appBrain.addToFavorite(widget.model);
                        }
                        setState(() {
                          
                        });
                      }, icon:  Icon( appBrain.favoriteMovies.value.contains(widget.model) ? Icons.favorite : Icons.favorite_border_outlined ),
                      color: appBrain.favoriteMovies.value.contains(widget.model) ? Colors.red : null,
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}