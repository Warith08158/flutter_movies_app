import 'package:flutter_movies_app/data/repository/movie_repository.dart';
import 'package:flutter_movies_app/domain/model/movie.dart';

class MovieModel {
  final MovieRepository movieRepository;

  MovieModel({required this.movieRepository});

  Future<List<Movie>> getIncomingMovies({
    required int limit,
    required int page,
  }) {
    return movieRepository.getUpcomingMovies(limit: limit, page: page);
  }

  //delete data from database
  Future<void> refresh() async {
    await movieRepository.deletePersistedData();
  }
}
