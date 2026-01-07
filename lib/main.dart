import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_movies_app/data/database/dao/movie_dao.dart';
import 'package:flutter_movies_app/data/database/database_mapper.dart';
import 'package:flutter_movies_app/data/network/apiClient/api_client.dart';
import 'package:flutter_movies_app/data/network/network_mapper.dart';
import 'package:flutter_movies_app/data/repository/movie_repository.dart';
import 'package:flutter_movies_app/domain/model/config.dart';
import 'package:flutter_movies_app/presentation/app/app.dart';
import 'package:logger/web.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final InitialData initialData = await _createInitialData();
  runApp(App(data: initialData));
}

class InitialData {
  final List<Provider> providers;

  InitialData({required this.providers});
}

Future<InitialData> _createInitialData() async {
  final Logger logger = Logger(
    printer: PrettyPrinter(),
    level: kDebugMode ? Level.trace : Level.off,
  );

  final Config config = await _loadConfig(logger);

  final ApiClient apiClient = ApiClient(
    rapidApiHost: config.rapidApiHost,
    rapidApiKey: config.rapidApiKey,
  );

  final NetworkMapper networkMapper = NetworkMapper();
  final MovieDao movieDao = MovieDao();
  final DatabaseMapper databaseMapper = DatabaseMapper();

  final MovieRepository movieRepository = MovieRepository(
    databaseMapper: databaseMapper,
    movieDao: movieDao,
    apiClient: apiClient,
    networkMapper: networkMapper,
    logger: logger,
  );

  return InitialData(
    providers: <Provider>[
      Provider<Logger>.value(value: logger),
      Provider<MovieRepository>.value(value: movieRepository),
    ],
  );
}

Future<Config> _loadConfig(Logger logger) async {
  late final String raw;

  try {
    raw = await rootBundle.loadString("assets/config/config.json");
  } catch (e) {
    logger.e(
      "Failed to load configuration file. Please make sure 'assets/config/config.json' file exists",
    );
    rethrow;
  }

  final Map<String, dynamic> json = jsonDecode(raw) as Map<String, dynamic>;

  return Config(
    rapidApiKey: json["rapidApiKey"] as String,
    rapidApiHost: json["rapidApiHost"] as String,
  );
}
