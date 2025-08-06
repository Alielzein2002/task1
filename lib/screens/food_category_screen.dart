// lib/screens/food_category_screen.dart
import 'package:flutter/material.dart';
import '../models/video_model.dart';
import '../services/video_api_service.dart';
import 'video_detail_screen.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_background.dart';
import '../widgets/theme_switcher_button.dart';
import '../widgets/language_switcher_button.dart';
import '../app_localizations.dart';

// A screen to display a list of food-related videos.
class FoodCategoryScreen extends StatefulWidget {
  const FoodCategoryScreen({super.key});

  @override
  State<FoodCategoryScreen> createState() => _FoodCategoryScreenState();
}

class _FoodCategoryScreenState extends State<FoodCategoryScreen> {
  // A Future to hold the asynchronous result of fetching food videos.
  late Future<List<Video>> _foodVideos;

  @override
  void initState() {
    super.initState();
    // Start fetching the videos as soon as the widget is initialized.
    _foodVideos = VideoApiService().fetchFoodVideos();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        title: localizations.foodCategory!,
        actions: const [
          LanguageSwitcherButton(),
          ThemeSwitcherButton(),
        ],
      ),
      body: CustomBackground(
        // FutureBuilder handles the asynchronous loading of videos.
        child: FutureBuilder<List<Video>>(
          future: _foodVideos,
          builder: (context, snapshot) {
            // Show a loading indicator while waiting for data.
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(color: theme.primaryColor),
              );
            // Show an error message if the data fetching fails.
            } else if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    localizations.errorLoadingData(snapshot.error.toString()),
                    style: theme.textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            // Show a message if no videos are found.
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  localizations.noFoodVideosAvailable!,
                  style: theme.textTheme.bodyLarge,
                ),
              );
            // If data is available, build the list of videos.
            } else {
              return ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: snapshot.data!.length,
                itemBuilder: (context, index) {
                  final video = snapshot.data![index];
                  return Card(
                    elevation: 10,
                    margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15.0),
                    ),
                    color: theme.cardColor,
                    // Use InkWell to make the entire card tappable.
                    child: InkWell(
                      onTap: () {
                        // Navigate to the video detail screen when tapped.
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => VideoDetailScreen(video: video),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Display the video thumbnail with loading/error handling.
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                              child: Image.network(
                                video.thumbnailUrl,
                                fit: BoxFit.cover,
                                height: 200,
                                width: double.infinity,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 200,
                                    color: theme.cardColor,
                                    child: Center(
                                      child: Icon(
                                        Icons.broken_image,
                                        size: 60,
                                        color: theme.primaryColor,
                                      ),
                                    ),
                                  );
                                },
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return Container(
                                    height: 200,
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
                              ),
                            ),
                            const SizedBox(height: 15.0),
                            // Display the video title.
                            Text(
                              video.title,
                              style: theme.textTheme.titleLarge,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8.0),
                            // Display the video description if available.
                            if (video.description != null && video.description!.isNotEmpty)
                              Text(
                                video.description!,
                                style: theme.textTheme.bodyMedium,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}