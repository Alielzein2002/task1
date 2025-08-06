// lib/screens/favourites_screen.dart
import 'package:flutter/material.dart'; // Core Flutter widgets
import 'package:provider/provider.dart'; // State management for FavouritesController
import '../services/favourites_controller.dart';
import 'movie_details.dart'; // Screen to show movie details
import '../widgets/custom_app_bar.dart'; // Import the CustomAppBar
import '../widgets/custom_background.dart'; // Import the CustomBackground
import '../widgets/theme_switcher_button.dart';
import '../widgets/language_switcher_button.dart'; // Import the language switcher
import '../app_localizations.dart'; // Import the localization file

// FavouritesScreen: Displays the list of movies a user has favorited.
class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
    
    // Watch the FavouritesController for changes and get the current user's favourite movies list
    final favouriteMovies = context.watch<FavouritesController>().favouriteMovies;

    return Scaffold(
      appBar: CustomAppBar(
        title: localizations.favoritesTitle!,
        automaticallyImplyLeading: false,
        actions: const [
          LanguageSwitcherButton(),
          ThemeSwitcherButton(),
        ],
      ),
      body: CustomBackground(
        child: favouriteMovies.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    localizations.noFavouritesYet!,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge,
                  ),
                ),
              )
            : ListView.builder(
                itemCount: favouriteMovies.length,
                itemBuilder: (context, index) {
                  final movie = favouriteMovies[index];

                  return Card(
                    color: theme.cardColor,
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12.0),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: movie.fullPosterUrl.isNotEmpty
                            ? Image.network(
                                movie.fullPosterUrl,
                                width: 60,
                                height: 90,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  width: 60,
                                  height: 90,
                                  color: theme.cardColor,
                                  child: Center(
                                    child: Icon(Icons.broken_image, color: theme.primaryColor, size: 30),
                                  ),
                                ),
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    width: 60,
                                    height: 90,
                                    color: theme.cardColor,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                        value: loadingProgress.expectedTotalBytes != null
                                            ? loadingProgress.cumulativeBytesLoaded /
                                                loadingProgress.expectedTotalBytes!
                                            : null,
                                        color: theme.primaryColor,
                                      ),
                                    ),
                                  );
                                },
                              )
                            : Container(
                                width: 60,
                                height: 90,
                                color: theme.cardColor,
                                child: Center(
                                  child: Icon(Icons.movie, color: theme.primaryColor, size: 30),
                                ),
                              ),
                      ),
                      title: Text(
                        movie.title,
                        style: theme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            movie.overview,
                            style: theme.textTheme.bodySmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                movie.voteAverage?.toStringAsFixed(1) ?? 'N/A',
                                style: theme.textTheme.bodySmall,
                              ),
                              const SizedBox(width: 15),
                              Icon(Icons.calendar_today, color: theme.colorScheme.secondary, size: 14),
                              const SizedBox(width: 4),
                              Text(
                                movie.releaseDate ?? 'N/A',
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: Icon(Icons.favorite, color: theme.primaryColor, size: 28),
                        onPressed: () {
                          Provider.of<FavouritesController>(context, listen: false)
                              .removeFromFavourites(movie.toMap());
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              // REFAC: Use the localized method for the snackbar content
                              content: Text(localizations.removedFromFavourites(movie.title)),
                            ),
                          );
                        },
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MovieDetailsScreen(movie: movie),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}