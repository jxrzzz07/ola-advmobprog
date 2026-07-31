import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../widgets/movie_tile.dart';
import 'favorite_screen.dart';

class MovieListScreen extends StatelessWidget {

  MovieListScreen({super.key});

  final List<Movie> movies = const [

    Movie(title: "La La Land"),
    Movie(title: "The Beekeeper"),
    Movie(title: "Avengers: Doomsday"),
    Movie(title: "Until Dawn"),
    Movie(title: "Straw"),
    Movie(title: "Spider-Man: Brand New Day"),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        elevation: 0,

        title: const Text(
          "🎬 DisFlix +",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [
  Padding(
    padding: const EdgeInsets.only(right: 12),
    child: TextButton.icon(
      style: TextButton.styleFrom(
        foregroundColor: const Color.fromARGB(255, 100, 27, 21),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const FavoriteScreen(),
          ),
        );
      },
      icon: const Icon(
        Icons.favorite,
        size: 20,
      ),
      label: const Text(
        "Favorites",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  ),
],
      ),

      body: Column(

        children: [

          Container(

            width: double.infinity,

            margin: const EdgeInsets.all(16),

            padding: const EdgeInsets.all(18),

            decoration: BoxDecoration(

              color: const Color.fromARGB(255, 100, 27, 21),

              borderRadius:
                  BorderRadius.circular(20),

            ),

            child: const Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(

                  "Discover Movies",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 24,

                    fontWeight: FontWeight.bold,

                  ),
                ),

                SizedBox(height: 5),

                Text(

                  "Choose your favorite movies.",

                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

              ],
            ),
          ),

          Expanded(

            child: ListView.builder(

              itemCount: movies.length,

              itemBuilder: (context,index){

                return MovieTile(
                  movie: movies[index],
                );

              },

            ),

          )

        ],
      ),
    );
  }
}