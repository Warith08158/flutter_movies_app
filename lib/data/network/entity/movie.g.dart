// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpcomingMovies _$UpcomingMoviesFromJson(Map<String, dynamic> json) =>
    UpcomingMovies(
      page: parseInt(json['page']),
      next: json['next'] as String,
      entries: parseInt(json['entries']),
      results: (json['results'] as List<dynamic>)
          .map((e) => MovieEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UpcomingMoviesToJson(UpcomingMovies instance) =>
    <String, dynamic>{
      'page': instance.page,
      'next': instance.next,
      'entries': instance.entries,
      'results': instance.results,
    };

MovieEntity _$MovieEntityFromJson(Map<String, dynamic> json) => MovieEntity(
  id: json['_id'] as String,
  resultId: json['id'] as String,
  primaryImage: json['primaryImage'] == null
      ? null
      : PrimaryImage.fromJson(json['primaryImage'] as Map<String, dynamic>),
  titleType: TitleType.fromJson(json['titleType'] as Map<String, dynamic>),
  titleText: OriginalTitleText.fromJson(
    json['titleText'] as Map<String, dynamic>,
  ),
  originalTitleText: OriginalTitleText.fromJson(
    json['originalTitleText'] as Map<String, dynamic>,
  ),
  releaseYear: json['releaseYear'] == null
      ? null
      : ReleaseYear.fromJson(json['releaseYear'] as Map<String, dynamic>),
  releaseDate: ReleaseDate.fromJson(
    json['releaseDate'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$MovieEntityToJson(MovieEntity instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'id': instance.resultId,
      'primaryImage': instance.primaryImage,
      'titleType': instance.titleType,
      'titleText': instance.titleText,
      'originalTitleText': instance.originalTitleText,
      'releaseYear': instance.releaseYear,
      'releaseDate': instance.releaseDate,
    };

OriginalTitleText _$OriginalTitleTextFromJson(Map<String, dynamic> json) =>
    OriginalTitleText(
      text: json['text'] as String,
      typename: json['__typename'] as String,
    );

Map<String, dynamic> _$OriginalTitleTextToJson(OriginalTitleText instance) =>
    <String, dynamic>{'text': instance.text, '__typename': instance.typename};

PrimaryImage _$PrimaryImageFromJson(Map<String, dynamic> json) => PrimaryImage(
  id: json['id'] as String,
  width: parseInt(json['width']),
  height: parseInt(json['height']),
  url: json['url'] as String,
  caption: Caption.fromJson(json['caption'] as Map<String, dynamic>),
  typename: json['__typename'] as String,
);

Map<String, dynamic> _$PrimaryImageToJson(PrimaryImage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'width': instance.width,
      'height': instance.height,
      'url': instance.url,
      'caption': instance.caption,
      '__typename': instance.typename,
    };

Caption _$CaptionFromJson(Map<String, dynamic> json) => Caption(
  plainText: json['plainText'] as String,
  typename: json['__typename'] as String,
);

Map<String, dynamic> _$CaptionToJson(Caption instance) => <String, dynamic>{
  'plainText': instance.plainText,
  '__typename': instance.typename,
};

ReleaseDate _$ReleaseDateFromJson(Map<String, dynamic> json) => ReleaseDate(
  day: parseInt(json['day']),
  month: parseInt(json['month']),
  year: parseInt(json['year']),
  country: json['country'] == null
      ? null
      : OriginalTitleText.fromJson(json['country'] as Map<String, dynamic>),
  typename: json['__typename'] as String,
);

Map<String, dynamic> _$ReleaseDateToJson(ReleaseDate instance) =>
    <String, dynamic>{
      'day': instance.day,
      'month': instance.month,
      'year': instance.year,
      'country': instance.country,
      '__typename': instance.typename,
    };

ReleaseYear _$ReleaseYearFromJson(Map<String, dynamic> json) => ReleaseYear(
  year: parseInt(json['year']),
  endYear: json['endYear'],
  typename: json['__typename'] as String,
);

Map<String, dynamic> _$ReleaseYearToJson(ReleaseYear instance) =>
    <String, dynamic>{
      'year': instance.year,
      'endYear': instance.endYear,
      '__typename': instance.typename,
    };

TitleType _$TitleTypeFromJson(Map<String, dynamic> json) => TitleType(
  displayableProperty: json['displayableProperty'] == null
      ? null
      : DisplayableProperty.fromJson(
          json['displayableProperty'] as Map<String, dynamic>,
        ),
  text: json['text'] as String,
  id: json['id'] as String,
  isSeries: json['isSeries'] as bool,
  isEpisode: json['isEpisode'] as bool,
  categories: (json['categories'] as List<dynamic>?)
      ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
      .toList(),
  canHaveEpisodes: json['canHaveEpisodes'] as bool?,
  typename: json['__typename'] as String,
);

Map<String, dynamic> _$TitleTypeToJson(TitleType instance) => <String, dynamic>{
  'displayableProperty': instance.displayableProperty,
  'text': instance.text,
  'id': instance.id,
  'isSeries': instance.isSeries,
  'isEpisode': instance.isEpisode,
  'categories': instance.categories,
  'canHaveEpisodes': instance.canHaveEpisodes,
  '__typename': instance.typename,
};

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
  value: json['value'] as String,
  typename: json['__typename'] as String,
);

Map<String, dynamic> _$CategoryToJson(Category instance) => <String, dynamic>{
  'value': instance.value,
  '__typename': instance.typename,
};

DisplayableProperty _$DisplayablePropertyFromJson(Map<String, dynamic> json) =>
    DisplayableProperty(
      value: Caption.fromJson(json['value'] as Map<String, dynamic>),
      typename: json['__typename'] as String,
    );

Map<String, dynamic> _$DisplayablePropertyToJson(
  DisplayableProperty instance,
) => <String, dynamic>{
  'value': instance.value,
  '__typename': instance.typename,
};
