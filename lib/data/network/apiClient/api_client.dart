import 'package:dio/dio.dart';
import 'package:flutter_movies_app/data/network/entity/movie.dart';
import 'package:flutter_movies_app/domain/exceptions/network_exception.dart';

class ApiClient {
  late final Dio _dio;

  final String rapidApiHost;
  final String rapidApiKey;

  ApiClient({required this.rapidApiHost, required this.rapidApiKey}) {
    _dio = Dio()
      ..options.baseUrl = 'https://moviesdatabase.p.rapidapi.com'
      ..options.headers = {
        'x-rapidapi-host': rapidApiHost,
        'x-rapidapi-key': rapidApiKey,
      }
      ..options.responseType = ResponseType.json
      ..interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }

  Future<UpcomingMovies> getUpcomingMovies({
    required int limit,
    required int page,
  }) async {
    final Response response = await _dio.get(
      "/titles/x/upcoming",
      queryParameters: {"limit": limit, "page": page},
    );

    if (response.statusCode != null && response.statusCode! >= 400) {
      throw NetworkException(
        message: "Network error: an error occurred!",
        statusMessage: response.statusMessage!,
        statusCode: response.statusCode!,
      );
    } else if (response.statusCode != null) {
      return UpcomingMovies.fromJson(response.data as Map<String, dynamic>);
    } else {
      throw Exception("Network Error: unknown error!");
    }
  }
}
