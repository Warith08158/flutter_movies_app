import 'package:flutter_movies_app/data/database/entity/movie_db_entity.dart';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

abstract class BaseDao {
  static const String _dbName = "movies.db.com";
  static const int _dbVersion = 1;

  Database? _database;

  @protected
  Future<Database> getDb() async {
    _database ??= await _getDb();
    return _database!;
  }

  Future<Database> _getDb() async {
    final String databasesPath = await getDatabasesPath();
    final String path = join(databasesPath, _dbName);

    final Database database = await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        final Batch batch = db.batch();
        _createmoviesTable(batch);
        await batch.commit();
      },
    );

    return database;
  }

  //create movies table
  void _createmoviesTable(Batch bacth) {
    const String sql =
        '''
    CREATE TABLE movies (
      ${MovieDbEntity.fieldId} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${MovieDbEntity.fieldMovieId} TEXT NOT NULL,
      ${MovieDbEntity.fieldTitle} TEXT NOT NULL,
      ${MovieDbEntity.fieldImageUrl} TEXT NULL,
      ${MovieDbEntity.fieldReleaseDate} INTEGER NOT NULL
    )''';

    bacth.execute(sql);
  }
}
