import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie_db_entity.g.dart';

@JsonSerializable()
class MovieDbEntity {
  static const String fieldId = "id";
  static const String fieldMovieId = "movie_id";
  static const String fieldTitle = "title";
  static const String fieldImageUrl = "image_url";
  static const String fieldReleaseDate = "release_date";

  @JsonKey(name: fieldId)
  final int? id;

  @JsonKey(name: fieldMovieId)
  final String movieId;

  @JsonKey(name: fieldTitle)
  final String title;

  @JsonKey(name: fieldImageUrl)
  final String? imageUrl;

  @JsonKey(name: fieldReleaseDate)
  final int releaseDate;

  MovieDbEntity({
    this.id,
    required this.movieId,
    required this.title,
    this.imageUrl,
    required this.releaseDate,
  });

  Map<String, dynamic> toJson() => _$MovieDbEntityToJson(this);

  factory MovieDbEntity.fromJson(Map<String, dynamic> json) =>
      _$MovieDbEntityFromJson(json);
}
