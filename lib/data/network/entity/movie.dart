import 'package:flutter_movies_app/utils/helpers.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movie.g.dart';

@JsonSerializable()
class UpcomingMovies {
  @JsonKey(name: "page")
  final int page;
  @JsonKey(name: "next")
  final String next;
  @JsonKey(name: "entries")
  final int entries;
  @JsonKey(name: "results")
  final List<MovieEntity> results;

  UpcomingMovies({
    required this.page,
    required this.next,
    required this.entries,
    required this.results,
  });

  factory UpcomingMovies.fromJson(Map<String, dynamic> json) =>
      _$UpcomingMoviesFromJson(json);
}

@JsonSerializable()
class MovieEntity {
  @JsonKey(name: "_id")
  final String id;
  @JsonKey(name: "id")
  final String resultId;
  @JsonKey(name: "primaryImage")
  final PrimaryImage? primaryImage;
  @JsonKey(name: "titleType")
  final TitleType titleType;
  @JsonKey(name: "titleText")
  final OriginalTitleText titleText;
  @JsonKey(name: "originalTitleText")
  final OriginalTitleText originalTitleText;
  @JsonKey(name: "releaseYear")
  final ReleaseYear? releaseYear;
  @JsonKey(name: "releaseDate")
  final ReleaseDate releaseDate;

  MovieEntity({
    required this.id,
    required this.resultId,
    required this.primaryImage,
    required this.titleType,
    required this.titleText,
    required this.originalTitleText,
    required this.releaseYear,
    required this.releaseDate,
  });

  factory MovieEntity.fromJson(Map<String, dynamic> json) =>
      _$MovieEntityFromJson(json);
}

@JsonSerializable()
class OriginalTitleText {
  @JsonKey(name: "text")
  final String text;
  @JsonKey(name: "__typename")
  final String typename;

  OriginalTitleText({required this.text, required this.typename});

  factory OriginalTitleText.fromJson(Map<String, dynamic> json) =>
      _$OriginalTitleTextFromJson(json);
}

@JsonSerializable()
class PrimaryImage {
  @JsonKey(name: "id")
  final String id;
  @JsonKey(name: "width")
  final int width;
  @JsonKey(name: "height")
  final int height;
  @JsonKey(name: "url")
  final String url;
  @JsonKey(name: "caption")
  final Caption caption;
  @JsonKey(name: "__typename")
  final String typename;

  PrimaryImage({
    required this.id,
    required this.width,
    required this.height,
    required this.url,
    required this.caption,
    required this.typename,
  });

  factory PrimaryImage.fromJson(Map<String, dynamic> json) =>
      _$PrimaryImageFromJson(json);
}

@JsonSerializable()
class Caption {
  @JsonKey(name: "plainText")
  final String plainText;
  @JsonKey(name: "__typename")
  final String typename;

  Caption({required this.plainText, required this.typename});

  factory Caption.fromJson(Map<String, dynamic> json) =>
      _$CaptionFromJson(json);
}

@JsonSerializable()
class ReleaseDate {
  @JsonKey(name: "day")
  final int day;
  @JsonKey(name: "month")
  final int month;
  @JsonKey(name: "year")
  final int year;
  @JsonKey(name: "country")
  final OriginalTitleText? country;
  @JsonKey(name: "__typename")
  final String typename;

  ReleaseDate({
    required this.day,
    required this.month,
    required this.year,
    this.country,
    required this.typename,
  });

  factory ReleaseDate.fromJson(Map<String, dynamic> json) =>
      _$ReleaseDateFromJson(json);
}

@JsonSerializable()
class ReleaseYear {
  @JsonKey(name: "year")
  final int year;
  @JsonKey(name: "endYear")
  final dynamic endYear;
  @JsonKey(name: "__typename")
  final String typename;

  ReleaseYear({
    required this.year,
    required this.endYear,
    required this.typename,
  });

  factory ReleaseYear.fromJson(Map<String, dynamic> json) =>
      _$ReleaseYearFromJson(json);
}

@JsonSerializable()
class TitleType {
  @JsonKey(name: "displayableProperty")
  final DisplayableProperty? displayableProperty;
  @JsonKey(name: "text")
  final String text;
  @JsonKey(name: "id")
  final String id;
  @JsonKey(name: "isSeries")
  final bool isSeries;
  @JsonKey(name: "isEpisode")
  final bool isEpisode;
  @JsonKey(name: "categories")
  final List<Category>? categories;
  @JsonKey(name: "canHaveEpisodes")
  final bool? canHaveEpisodes;
  @JsonKey(name: "__typename")
  final String typename;

  TitleType({
    this.displayableProperty,
    required this.text,
    required this.id,
    required this.isSeries,
    required this.isEpisode,
    this.categories,
    this.canHaveEpisodes,
    required this.typename,
  });

  factory TitleType.fromJson(Map<String, dynamic> json) =>
      _$TitleTypeFromJson(json);
}

@JsonSerializable()
class Category {
  @JsonKey(name: "value")
  final String value;
  @JsonKey(name: "__typename")
  final String typename;

  Category({required this.value, required this.typename});

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}

@JsonSerializable()
class DisplayableProperty {
  @JsonKey(name: "value")
  final Caption value;
  @JsonKey(name: "__typename")
  final String typename;

  DisplayableProperty({required this.value, required this.typename});

  factory DisplayableProperty.fromJson(Map<String, dynamic> json) =>
      _$DisplayablePropertyFromJson(json);
}
