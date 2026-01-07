import 'package:flutter_movies_app/data/database/dao/movie_dao.dart';
import 'package:flutter_movies_app/data/database/database_mapper.dart';
import 'package:flutter_movies_app/data/database/entity/movie_db_entity.dart';
import 'package:flutter_movies_app/data/network/apiClient/api_client.dart';
import 'package:flutter_movies_app/data/network/entity/movie.dart';
import 'package:flutter_movies_app/data/network/network_mapper.dart';
import 'package:flutter_movies_app/domain/model/movie.dart';
import 'package:logger/web.dart';

class MovieRepository {
  final ApiClient apiClient;
  final NetworkMapper networkMapper;
  final MovieDao movieDao;
  final DatabaseMapper databaseMapper;
  final Logger logger;

  MovieRepository({
    required this.apiClient,
    required this.networkMapper,
    required this.movieDao,
    required this.databaseMapper,
    required this.logger,
  });

  Future<List<Movie>> getUpcomingMovies({
    required int limit,
    required int page,
  }) async {
    try {
      //get movies from database
      final List<MovieDbEntity> moviesFromDatabase = await movieDao.getMany(
        limit: limit,
        offset: (page * limit) - limit,
      );

      if (moviesFromDatabase.isNotEmpty) {
        return databaseMapper.toMovies(moviesFromDatabase);
      }

      //if empty get from remote apis and return
      final UpcomingMovies upcomingMovies = await apiClient.getUpcomingMovies(
        limit: limit,
        page: page,
      );

      movieDao.insertMany(
        databaseMapper.toMovieDbEntity(upcomingMovies.results),
      );

      return networkMapper.toMovies(upcomingMovies.results);
    } catch (e) {
      logger.e(e.toString(), error: e);

      rethrow;
    }
  }

  Future<void> deletePersistedData() async {
    try {
      await movieDao.deleteAll();
    } catch (e) {
      logger.e(e.toString(), error: e);

      rethrow;
    }
  }
}
