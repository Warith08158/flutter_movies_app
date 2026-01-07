// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_db_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MovieDbEntity _$MovieDbEntityFromJson(Map<String, dynamic> json) =>
    MovieDbEntity(
      id: json['id'] as int?,
      movieId: json['movie_id'] as String,
      title: json['title'] as String,
      imageUrl: json['image_url'] as String?,
      releaseDate: (json['release_date'] as num).toInt(),
    );

Map<String, dynamic> _$MovieDbEntityToJson(MovieDbEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'movie_id': instance.movieId,
      'title': instance.title,
      'image_url': instance.imageUrl,
      'release_date': instance.releaseDate,
    };
