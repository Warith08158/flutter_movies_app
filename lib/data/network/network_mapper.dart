import 'package:flutter_movies_app/data/network/entity/movie.dart';
import 'package:flutter_movies_app/domain/exceptions/mapper_exception.dart';
import 'package:flutter_movies_app/domain/model/movie.dart';

class NetworkMapper {
  Movie toMovie(MovieEntity entity) {
    try {
      return Movie(
        id: entity.id,
        title: entity.titleText.text,
        releaseDate: DateTime(
          entity.releaseDate.year,
          entity.releaseDate.month,
          entity.releaseDate.day,
        ),
        imageUrl: entity.primaryImage?.url,
      );
    } catch (e) {
      throw MapperException<MovieEntity, Movie>(e.toString());
    }
  }

  List<Movie> toMovies(List<MovieEntity> entities) {
    final List<Movie> movies = [];

    for (final entity in entities) {
      movies.add(toMovie(entity));
    }

    return movies;
  }
}
