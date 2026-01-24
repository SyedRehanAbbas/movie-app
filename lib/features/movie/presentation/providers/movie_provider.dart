import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:movie_app/features/movie/domain/usecases/get_movie_trailer.dart';
import '../../data/models/movie_details.dart';
import '../../data/models/movie_model.dart';
import '../../domain/usecases/get_movie_details.dart';
import '../../domain/usecases/get_upcomingMovies.dart';

class MovieProvider with ChangeNotifier {
  final GetUpcomingMovies getUpcomingMovies;
  final GetMovieDetails getMovieDetails;
  final GetMovieTrailer getMovieTrailer;

  MovieProvider({
    required this.getUpcomingMovies,
    required this.getMovieDetails,
    required this.getMovieTrailer,
  });

  List<Movie> _movies = [];
  MovieDetails? _selectedMovie;
  bool _isLoading = false;
  String? _error;

  List<Movie> get movies => _movies;
  MovieDetails? get selectedMovie => _selectedMovie;
  bool get isLoading => _isLoading;
  String? get error => _error;

  String? _trailerUrl;
  String? get trailerUrl => _trailerUrl;


  Future<void> fetchUpcomingMovies() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getUpcomingMovies();

    result.fold(
          (failure) {
        _error = failure.message;
        _movies = [];
      },
          (movies) {
        _movies = movies;
      },
    );
    _isLoading = false;
    notifyListeners();
  }


  Future<void> fetchMovieDetails(int movieId) async {
    _isLoading = true;
    _error = null;
    _selectedMovie = null;
    notifyListeners();

    final result = await getMovieDetails(movieId);


    result.fold(
          (failure) {
        _error = failure.message;
        _selectedMovie = null;
      },
          (movieDetails) {
        _selectedMovie = movieDetails;
      },
    );
    _isLoading = false;
    notifyListeners();
  }


  Future<String?> fetchMovieTrailer(int movieId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getMovieTrailer(movieId);

    _isLoading = false;

    return result.fold(
          (failure) {
        _error = failure.message;
        notifyListeners();
        return null;
      },
          (response) {
        final selected =
            response.results.firstWhereOrNull(
                  (v) => v.site == 'YouTube' &&
                  v.type == 'Trailer' &&
                  v.official,
            ) ??
                response.results.firstWhereOrNull(
                      (v) => v.site == 'YouTube' &&
                      v.type == 'Trailer',
                ) ??
                response.results.firstWhereOrNull(
                      (v) => v.site == 'YouTube',
                );

        if (selected == null) {
          _error = 'No trailer available';
          notifyListeners();
          return null;
        }

        final youtubeUrl =
            'https://www.youtube.com/watch?v=${selected.key}';

        _trailerUrl = youtubeUrl;
        notifyListeners();
        return youtubeUrl;
      },
    );
  }



}

