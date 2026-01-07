import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_movies_app/domain/model/movie.dart';

import 'package:intl/intl.dart';

class MovieTile extends StatelessWidget {
  final Movie movie;
  static const double imageSize = 100;

  const MovieTile({required this.movie});

  @override
  Widget build(BuildContext context) {
    final DateFormat dateFormatter = DateFormat.yMd();

    return Card(
      child: Row(
        spacing: 10,
        children: [
          if (movie.imageUrl != null)
            ClipRRect(
              borderRadius: const BorderRadiusGeometry.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              child: CachedNetworkImage(
                imageUrl: movie.imageUrl!,
                width: imageSize,
                height: imageSize,
                fit: BoxFit.cover,
              ),
            )
          else
            const _PlaceholderImage(size: imageSize),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(dateFormatter.format(movie.releaseDate)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  final double size;

  const _PlaceholderImage({required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: const BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadiusGeometry.only(
          topLeft: Radius.circular(10),
          bottomLeft: Radius.circular(10),
        ),
      ),
      child: const Center(
        child: Icon(Icons.image_not_supported, color: Colors.black, size: 24),
      ),
    );
  }
}
