import 'package:flutter/material.dart';
import 'package:flutter_movies_app/data/repository/movie_repository.dart';
import 'package:flutter_movies_app/domain/model/movie.dart';
import 'package:flutter_movies_app/presentation/movie/movie_model.dart';
import 'package:flutter_movies_app/presentation/movie/movie_tile.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';

class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});

  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  late final PagingController _pagingController;
  late final MovieModel _movieModel;

  @override
  void initState() {
    super.initState();

    _movieModel = MovieModel(
      movieRepository: Provider.of<MovieRepository>(context, listen: false),
    );

    _pagingController = PagingController<int, Movie>(
      getNextPageKey: (state) =>
          state.lastPageIsEmpty ? null : state.nextIntPageKey,
      fetchPage: (pageKey) =>
          _movieModel.getIncomingMovies(limit: 10, page: pageKey),
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "UPCOMING MOVIES",
          style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: PagingListener(
          controller: _pagingController,
          builder: (context, state, fetchNextPage) => PagedListView<int, Movie>(
            state: state as PagingState<int, Movie>,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) => MovieTile(movie: item),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _refresh() async {
    await _movieModel.refresh();
    _pagingController.refresh();
  }
}
