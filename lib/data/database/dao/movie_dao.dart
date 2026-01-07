import 'package:flutter_movies_app/data/database/dao/base_dao.dart';
import 'package:flutter_movies_app/data/database/entity/movie_db_entity.dart';
import 'package:sqflite/sqflite.dart';

class MovieDao extends BaseDao {
  static const String _tableName = "movies";

  Future<void> insertMany(List<MovieDbEntity> movies) async {
    final Database database = await getDb();

    await database.transaction((txn) async {
      for (final movie in movies) {
        txn.insert(_tableName, movie.toJson());
      }
    });
  }

  Future<List<MovieDbEntity>> getMany({int? limit, int? offset}) async {
    final Database database = await getDb();

    final List<Map<String, dynamic>> results = await database.query(
      _tableName,
      limit: limit,
      offset: offset,
      orderBy: '${MovieDbEntity.fieldMovieId} ASC',
    );

    return List.generate(results.length, (index) {
      return MovieDbEntity.fromJson(results[index]);
    });
  }

  Future<void> deleteAll() async {
    final Database database = await getDb();
    await database.delete(_tableName);
  }
}
