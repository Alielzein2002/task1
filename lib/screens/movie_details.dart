// lib/screens/movie_details.dart
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../models/movie.dart';
import '../services/tmdb_api.dart';
import '../widgets/custom_app_bar.dart'; // Import custom app bar
import '../widgets/custom_background.dart'; // Import custom background
import '../app_localizations.dart'; // Import localization

class MovieDetailsScreen extends StatefulWidget {
  final Movie movie;
  const MovieDetailsScreen({super.key, required this.movie});

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  late Future<Movie> _movieDetailsFuture;
  late YoutubePlayerController _youtubePlayerController;
  String? _trailerKey;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    _movieDetailsFuture = TmdbApi.fetchMovieDetails(widget.movie.id);
    _fetchTrailer();
  }

  Future<void> _fetchTrailer() async {
    try {
      final videoKeys = await TmdbApi.fetchMovieVideoKeys(widget.movie.id);
      if (videoKeys.isNotEmpty) {
        setState(() {
          _trailerKey = videoKeys.first;
          _youtubePlayerController = YoutubePlayerController(
            initialVideoId: _trailerKey!,
            flags: const YoutubePlayerFlags(autoPlay: false, mute: false, controlsVisibleAtStart: true),
          )..addListener(_listener);
        });
      }
    } catch (e) {
      debugPrint('Error fetching trailer: $e');
    }
  }

  void _listener() {
    if (_youtubePlayerController.value.isReady && !_isPlayerReady) {
      _isPlayerReady = true;
    }
  }

  @override
  void deactivate() {
    if (_trailerKey != null) {
      _youtubePlayerController.pause();
    }
    super.deactivate();
  }

  @override
  void dispose() {
    if (_trailerKey != null) {
      _youtubePlayerController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      // Use CustomAppBar
      appBar: CustomAppBar(
        title: widget.movie.title,
      ),
      // Use CustomBackground
      body: CustomBackground(
        child: FutureBuilder<Movie>(
          future: _movieDetailsFuture,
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
                  localizations.errorDetailsMessage(snapshot.error.toString()),
                  style: theme.textTheme.bodyMedium,
                ),
              );
            } else if (snapshot.hasData) {
              final detailedMovie = snapshot.data!;
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _trailerKey != null
                        ? YoutubePlayer(
                            controller: _youtubePlayerController,
                            showVideoProgressIndicator: true,
                            progressIndicatorColor: theme.primaryColor,
                            progressColors: ProgressBarColors(
                              playedColor: theme.primaryColor,
                              handleColor: theme.primaryColor,
                            ),
                          )
                        : Container(
                            height: 220,
                            color: theme.colorScheme.surfaceVariant,
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.videocam_off,
                                    color: theme.iconTheme.color,
                                    size: 60,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    localizations.noTrailerAvailable!,
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            detailedMovie.title,
                            style: theme.textTheme.headlineLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 20),
                              const SizedBox(width: 5),
                              Text(
                                detailedMovie.voteAverage?.toStringAsFixed(1) ?? 'N/A',
                                style: theme.textTheme.bodyLarge,
                              ),
                              const SizedBox(width: 20),
                              Icon(Icons.calendar_today, color: theme.colorScheme.secondary, size: 18),
                              const SizedBox(width: 5),
                              Text(
                                detailedMovie.releaseDate ?? 'N/A',
                                style: theme.textTheme.bodyLarge,
                              ),
                              if (detailedMovie.runtime != null) ...[
                                const SizedBox(width: 20),
                                Icon(Icons.access_time, color: theme.colorScheme.secondary, size: 18),
                                const SizedBox(width: 5),
                                Text(
                                  localizations.runtimeInMinutes(detailedMovie.runtime!),
                                  style: theme.textTheme.bodyLarge,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 25),
                          if (detailedMovie.genres != null && detailedMovie.genres!.isNotEmpty)
                            _buildSectionContainer(title: localizations.genresTitle!, content: detailedMovie.genres!.join(', ')),
                          const SizedBox(height: 20),
                          _buildSectionContainer(title: localizations.overviewTitle!, content: detailedMovie.overview),
                          const SizedBox(height: 20),
                          if (detailedMovie.cast != null && detailedMovie.cast!.isNotEmpty)
                            _buildSectionContainer(title: localizations.starringTitle!, content: detailedMovie.cast!.join(', ')),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return Center(child: Text(localizations.noMovieData!, style: theme.textTheme.bodyLarge));
          },
        ),
      ),
    );
  }

  Widget _buildSectionContainer({required String title, required String content}) {
    final theme = Theme.of(context);

    return Card(
      color: theme.cardColor,
      margin: EdgeInsets.zero,
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                content,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}