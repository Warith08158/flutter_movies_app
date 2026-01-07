import 'package:freezed_annotation/freezed_annotation.dart';

part 'config.freezed.dart';

@freezed
abstract class Config with _$Config {
  const factory Config({
    required String rapidApiKey,
    required String rapidApiHost,
  }) = _Config;
}
