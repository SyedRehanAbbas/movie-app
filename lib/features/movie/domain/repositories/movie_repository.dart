import 'package:dartz/dartz.dart';
import 'package:movie_app/features/movie/data/models/movie_trailer.dart';

import '../../../../core/errors/failures.dart';
import '../../data/models/movie_details.dart';
import '../../data/models/movie_model.dart';

abstract class MovieRepository {
  Future<Either<Failure, List<Movie>>> getUpcomingMovies();
  Future<Either<Failure, MovieDetails>> getMovieDetails(int movieId);
  Future<Either<Failure, MovieVideosResponse>> getMovieTrailer(int movieId);
}

