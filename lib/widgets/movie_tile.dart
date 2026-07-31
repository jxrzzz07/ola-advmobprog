import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/movie.dart';
import '../providers/favorites_provider.dart';

class MovieTile extends StatelessWidget {
  final Movie movie;

  const MovieTile({
    super.key,
    required this.movie,
  });

  @override
Widget build(BuildContext context) {
  return Consumer<FavoritesProvider>(
    builder: (context, provider, child) {
      final bool added = provider.isFavorite(movie);

      return Card(
        elevation: 8,
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                height: 90,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.red.shade100,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.movie,
                  color: const Color.fromARGB(255, 100, 27, 21),
                  size: 45,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 18,
                        ),
                        SizedBox(width: 5),
                        Text("4.8"),
                      ],
                    ),

                    const SizedBox(height: 10),

                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            added ? Colors.green : const Color.fromARGB(255, 100, 27, 21),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                      ),

                      onPressed: added
                          ? null
                          : () {
                              provider.addFavorite(movie);

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "${movie.title} added!",
                                  ),
                                ),
                              );
                            },

                      icon: Icon(
                        added
                            ? Icons.check_circle
                            : Icons.favorite,
                      ),

                      label: Text(
                        added
                            ? "Added to Favorites"
                            : "Add to Favorites",
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
}
  