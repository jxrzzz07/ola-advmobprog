import 'package:flutter/material.dart';
import '../models/movie.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Movie> _favorites = [];

  List<Movie> get favorites => _favorites;


bool isFavorite(Movie movie) {
  return _favorites.any((m) => m.title == movie.title);
}

  void addFavorite(Movie movie) {
  if (!_favorites.any((m) => m.title == movie.title)) {
    _favorites.add(movie);
    notifyListeners();
  }
}

  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }

  int get totalFavorites => _favorites.length;
}