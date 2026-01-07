import 'package:flutter/material.dart';
import 'package:flutter_movies_app/main.dart';
import 'package:flutter_movies_app/presentation/movie/movie_list_screen.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  final InitialData data;

  const App({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: data.providers,
      builder: (context, child) => const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: MovieListScreen(),
      ),
    );
  }
}
