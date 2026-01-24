
import 'package:movie_app/core/network/dio_client.dart'; // Use DioClient
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie/data/models/movie_details.dart';
import 'package:movie_app/features/movie/data/models/movie_trailer.dart';

abstract class MovieRemoteDataSource {
  Future<UpcomingMoviesResponse> getUpcomingMovies();
  Future<MovieDetails> getMovieDetail(int id);
  Future<MovieVideosResponse> getMovieTrailer(int id);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final DioClient dioClient;

  MovieRemoteDataSourceImpl({required this.dioClient});

  @override
  Future<UpcomingMoviesResponse> getUpcomingMovies() async {
    final response = await dioClient.get(
      '/movie/upcoming',
    );
    return UpcomingMoviesResponse.fromJson(response.data);
  }

  @override
  Future<MovieDetails> getMovieDetail(int id) async {
    final response = await dioClient.get(
      '/movie/$id',
    );
    return MovieDetails.fromJson(response.data);
  }

  @override
  Future<MovieVideosResponse> getMovieTrailer(int id) async {
    final response = await dioClient.get(
      '/movie/$id/videos',
    );
    return MovieVideosResponse.fromJson(response.data);
  }
}
