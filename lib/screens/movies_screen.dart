// lib/screens/movies_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task1/widgets/language_switcher_button.dart';

import '../services/favourites_controller.dart';
import '../models/movie.dart';
import 'movie_details.dart';
import '../services/tmdb_api.dart';

import '../widgets/custom_app_bar.dart';
import '../widgets/custom_background.dart';
import '../widgets/theme_switcher_button.dart';
import '../app_localizations.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  late Future<List<Movie>> _popularMovies;

  @override
  void initState() {
    super.initState();
    _popularMovies = TmdbApi.fetchPopularMovies();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: localizations.moviesTitle!,
        actions: const [
          // REFAC: Removed the heart icon IconButton that pushed to FavouritesScreen.
          // This prevents the navigation issue and is a better UX.
          LanguageSwitcherButton(),
          ThemeSwitcherButton(),
        ],
      ),
      body: CustomBackground(
        child: FutureBuilder<List<Movie>>(
          future: _popularMovies,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text(
                  localizations.errorLoadingMovies(snapshot.error.toString()),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.primaryColor,
                    fontSize: 18,
                  ),
                ),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  localizations.noMoviesFound!,
                  style: theme.textTheme.bodyLarge,
                ),
              );
            } else {
              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  return MovieCard(movie: snapshot.data![index]);
                },
              );
            }
          },
        ),
      ),
    );
  }
}

// NOTE: The MovieCard widget logic is correct and does not need changes.
class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final favouritesController = Provider.of<FavouritesController>(context);
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    final bool isFavourite = favouritesController.favourites.any(
      (favMovieMap) => favMovieMap['id'] == movie.id,
    );

    return Card(
      color: theme.cardColor,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MovieDetailsScreen(movie: movie),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: movie.fullPosterUrl.isNotEmpty
                    ? Image.network(
                        movie.fullPosterUrl,
                        width: 100,
                        height: 150,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          width: 100,
                          height: 150,
                          color: theme.cardColor,
                          child: Center(
                            child: Icon(
                              Icons.broken_image,
                              color: theme.primaryColor,
                              size: 40,
                            ),
                          ),
                        ),
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            width: 100,
                            height: 150,
                            color: theme.cardColor,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: theme.primaryColor,
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            ),
                          );
                        },
                      )
                    : Container(
                        width: 100,
                        height: 150,
                        color: theme.cardColor,
                        child: Center(
                          child: Icon(
                            Icons.movie,
                            color: theme.primaryColor,
                            size: 40,
                          ),
                        ),
                      ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Montserrat',
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      movie.overview,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        fontFamily: 'Montserrat',
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          movie.voteAverage?.toStringAsFixed(1) ?? 'N/A',
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(width: 15),
                        Icon(
                          Icons.calendar_today,
                          color: theme.colorScheme.secondary,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          movie.releaseDate ?? 'N/A',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: IconButton(
                        icon: Icon(
                          isFavourite ? Icons.favorite : Icons.favorite_border,
                          color: isFavourite
                              ? theme.primaryColor
                              : theme.colorScheme.onSurfaceVariant,
                          size: 28,
                        ),
                        onPressed: () {
                          if (favouritesController.currentUserId == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(localizations.loginToFavourite!),
                              ),
                            );
                            return;
                          }

                          if (isFavourite) {
                            favouritesController.removeFromFavourites(movie.toMap());
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(localizations.removedFromFavourites(movie.title))),
                            );
                          } else {
                            favouritesController.addToFavourites(movie.toMap());
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(localizations.addedToFavourites(movie.title))),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}