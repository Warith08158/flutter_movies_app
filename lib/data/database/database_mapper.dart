import 'package:flutter_movies_app/data/database/entity/movie_db_entity.dart';
import 'package:flutter_movies_app/data/network/entity/movie.dart';
import 'package:flutter_movies_app/domain/exceptions/mapper_exception.dart';
import 'package:flutter_movies_app/domain/model/movie.dart';

class DatabaseMapper {
  List<Movie> toMovies(List<MovieDbEntity> entities) {
    return List.generate(entities.length, (index) {
      try {
        return Movie(
          id: entities[index].movieId,
          title: entities[index].title,
          releaseDate: DateTime.fromMicrosecondsSinceEpoch(
            entities[index].releaseDate,
          ),
          imageUrl: entities[index].imageUrl,
        );
      } catch (e) {
        throw MapperException<MovieDbEntity, Movie>(
          "Failed to match ${entities[index].id}",
        );
      }
    });
  }

  List<MovieDbEntity> toMovieDbEntity(List<MovieEntity> entities) {
    return List.generate(entities.length, (index) {
      return MovieDbEntity(
        movieId: entities[index].id,
        title: entities[index].titleText.text,
        releaseDate: DateTime(
          entities[index].releaseDate.year,
          entities[index].releaseDate.month,
          entities[index].releaseDate.day,
        ).microsecondsSinceEpoch,
        imageUrl: entities[index].primaryImage?.url,
      );
    });
  }
}
