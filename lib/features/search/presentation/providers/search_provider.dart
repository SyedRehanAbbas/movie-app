import 'package:flutter/material.dart';
import '../../../movie/data/models/movie_model.dart';

class SearchProvider with ChangeNotifier {
  final List<Movie> allMovies;

  SearchProvider({required this.allMovies});

  List<Movie> _searchResults = [];
  bool _isSearching = false;
  String? _searchError;

  List<Movie> get searchResults => _searchResults;
  bool get isSearching => _isSearching;
  String? get searchError => _searchError;

  // Track if user has performed a search
  bool _hasSearched = false;
  bool get hasSearched => _hasSearched;

  // Method to update search status (called e.g. on submit or manually)
  void setSearched(bool value) {
    _hasSearched = value;
    notifyListeners();
  }

  // This performs the search every time the query changes
  Future<void> search(String query) async {
    _isSearching = true;
    _searchError = null;
    notifyListeners();

    if (query.isEmpty) {
      _searchResults = [];
      _isSearching = false;
      _hasSearched = false;  // No active search if query is empty
      notifyListeners();
      return;
    }

    try {
      final results = allMovies.where((movie) {
        final title = movie.title.toLowerCase();
        final q = query.toLowerCase();
        return title.contains(q);
      }).toList();

      _searchResults = results;
      _hasSearched = true; // Set true here so UI shows results live as user types
    } catch (e) {
      _searchError = 'An error occurred while searching';
      _searchResults = [];
    }

    _isSearching = false;
    notifyListeners();
  }
}
