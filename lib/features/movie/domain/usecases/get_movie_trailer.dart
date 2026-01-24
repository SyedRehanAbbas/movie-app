import 'package:dartz/dartz.dart';
import 'package:movie_app/features/movie/data/models/movie_trailer.dart';
import '../../../../core/errors/failures.dart';
import '../../data/models/movie_details.dart';
import '../repositories/movie_repository.dart';

class GetMovieTrailer {
  final MovieRepository repository;

  GetMovieTrailer(this.repository);


  Future<Either<Failure, MovieVideosResponse>> call(int movieId) async {
    return await repository.getMovieTrailer(movieId);
  }
}

