import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';

import '../models/video_model.dart';
import '../services/video_api_service.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_background.dart';
import '../widgets/theme_switcher_button.dart'; // Import the theme button

// The main screen that composes the video player and info widgets.
class VideoDetailScreen extends StatelessWidget {
  final Video video;

  const VideoDetailScreen({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: video.title,
        onBackButtonPressed: () => Navigator.pop(context),
        actions: const [
          ThemeSwitcherButton(), // Add the theme toggle button here
        ],
      ),
      body: CustomBackground(
        child: Column(
          children: [
            VideoPlayerWidget(video: video),
            Expanded(
              child: SingleChildScrollView(
                child: VideoInfoWidget(video: video),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Manages the state and lifecycle of the video player.
class VideoPlayerWidget extends StatefulWidget {
  final Video video;
  const VideoPlayerWidget({super.key, required this.video});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  VideoPlayerController? _videoPlayerController;
  ChewieController? _chewieController;
  bool _isLoadingVideo = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeVideoPlayer();
  }

  Future<void> _initializeVideoPlayer() async {
    try {
      setState(() {
        _isLoadingVideo = true;
        _errorMessage = null;
      });

      final String videoUrl = widget.video.streamUrl?.isNotEmpty == true
          ? widget.video.streamUrl!
          : await VideoApiService().getVideoStreamUrl(widget.video.id);

      _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
      await _videoPlayerController!.initialize();

      _chewieController = ChewieController(
        videoPlayerController: _videoPlayerController!,
        autoPlay: true,
        looping: false,
        aspectRatio: _videoPlayerController!.value.aspectRatio,
      );
    } catch (e) {
      _errorMessage = 'Failed to load video. Please check your connection or video URL.';
      debugPrint('Video loading error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingVideo = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _videoPlayerController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get the current theme to use its colors
    final theme = Theme.of(context);

    if (_isLoadingVideo) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(
          child: CircularProgressIndicator(
            // Use theme's primary color for the indicator
            color: theme.primaryColor,
          ),
        ),
      );
    }
    if (_errorMessage != null) {
      return AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              _errorMessage!,
              style: TextStyle(
                // Use theme's primary color for the text
                color: theme.primaryColor,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }
    if (_chewieController != null && _chewieController!.videoPlayerController.value.isInitialized) {
      return AspectRatio(
        aspectRatio: _chewieController!.aspectRatio ?? 16 / 9,
        child: Chewie(controller: _chewieController!),
      );
    }
    return const SizedBox.shrink();
  }
}

// Displays the video title and description.
class VideoInfoWidget extends StatelessWidget {
  final Video video;
  const VideoInfoWidget({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    // Get the current theme to use its colors and text styles
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16.0),
          Text(
            video.title,
            style: theme.textTheme.titleLarge?.copyWith( // Use theme's titleLarge
              fontSize: 24,
              fontWeight: FontWeight.bold,
              fontFamily: 'Montserrat',
            ),
          ),
          const SizedBox(height: 10.0),
          if (video.description?.isNotEmpty == true)
            Text(
              video.description!,
              style: theme.textTheme.bodyMedium?.copyWith( // Use theme's bodyMedium
                fontSize: 16,
                fontFamily: 'Montserrat',
              ),
            ),
          const SizedBox(height: 20.0),
        ],
      ),
    );
  }
}