import 'package:flutter/material.dart';
import 'package:movies_starter/constants/api_constants.dart';
import 'package:movies_starter/models/movie_model.dart';
import 'package:movies_starter/widgets/category_capsule.dart';

class MovieDetailsScreen extends StatelessWidget {
  const MovieDetailsScreen({super.key, required this.model});

  final MovieModel model;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            //Image
            Container(
              height: size.height * 0.45,
              width: double.infinity,
              child:  Hero(
                tag: "movieposter_${model.id}",
                child: Image.network(
                  '${ApiConstants.imageBaseUrl}${model.posterPath}',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: MediaQuery.sizeOf(context).height * 0.54,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
                  color: Theme.of(context).colorScheme.surface
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10,),
                        Text(
                          model.originalTitle ?? 'Not found',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold,),
                        ),
                        const SizedBox(height: 15,),
                        Row(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.star,color: Colors.amber,),
                                const SizedBox(width: 4,),
                                Text("${model.voteAverage!.toStringAsFixed(1)}/10")
                              ],
                            ),
                            Spacer(),
                            Text(model.releaseDate ?? 'Not found')
                          ],
                        ),
                        const SizedBox(height: 15,),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            CategoryCapsule(title:  "Action"),
                            CategoryCapsule(title:  "Comedy"),
                            CategoryCapsule(title:  "Drama"),
                            CategoryCapsule(title:  "Horror"),
                            CategoryCapsule(title:  "Romance"),
                            CategoryCapsule(title:  "Thriller"),
                            
                          ],
                        ),
                        const SizedBox(height: 20,),
                        Text(model.overview ?? 'Not found', style: TextStyle(fontSize: 15,),),
                      ],
                    ),
                  ),
                ),
              ),
            )
            ,Positioned(
              top: 8,
              left: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                ),
                // padding: EdgeInsets.all(12),
                child: BackButton(),
              ),
            )
          ],
        ),
      ),
    );
  }
}