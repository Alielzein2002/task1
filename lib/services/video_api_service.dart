// lib/services/video_api_service.dart

import 'dart:convert'; // For JSON encoding/decoding
import 'package:http/http.dart' as http; // For making HTTP requests
import '../models/video_model.dart'; // Video data model

class VideoApiService {
  static const String _baseUrl = 'https://d2p4ou0is754xb.cloudfront.net'; // Base URL for the API

  // fetchFoodVideos: Fetches a list of on-demand food-related videos.
  Future<List<Video>> fetchFoodVideos() async {
    final response = await http.get(Uri.parse('$_baseUrl/av_getmobibasevideos?language=en')); // API call for food videos

    if (response.statusCode == 200) { // Check for successful response
      final Map<String, dynamic> responseBody = json.decode(response.body); // Decode JSON response

      List<Video> allFoodVideos = []; // List to store parsed videos

      final List<dynamic>? contentCategories = responseBody['Content'] as List<dynamic>?; // Access 'Content' array

      if (contentCategories == null) {
        throw Exception('API response "Content" key is missing or null.'); // Error if 'Content' is missing
      }

      // Iterate through categories, then video series, then individual videos to parse them
      for (var category in contentCategories) {
        if (category is Map<String, dynamic>) {
          final List<dynamic>? videoSeriesList = category['Videos'] as List<dynamic>?;

          if (videoSeriesList != null) {
            for (var series in videoSeriesList) {
              if (series is Map<String, dynamic>) {
                final List<dynamic>? individualVideos = series['Content'] as List<dynamic>?;

                if (individualVideos != null) {
                  for (var videoJson in individualVideos) {
                    if (videoJson is Map<String, dynamic>) {
                      try {
                        allFoodVideos.add(Video.fromJson(videoJson)); // Parse each video JSON into a Video object
                      } catch (e) {
                        print('Error parsing video JSON: $videoJson, Error: $e'); // Log parsing errors
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
      return allFoodVideos; // Return the list of parsed videos
    } else {
      throw Exception('Failed to load videos: ${response.statusCode}'); // Throw error for non-200 status codes
    }
  }

  // getVideoStreamUrl: Fetches the direct streaming URL for a given video ID.
  Future<String> getVideoStreamUrl(String videoId) async {
    final url = Uri.parse('$_baseUrl/av_getstreamvideo?id=$videoId'); // API call for video stream URL

    try {
      final response = await http.get(url); // Make the HTTP GET request

      if (response.statusCode == 200) { // Check for successful response
        String cleanedUrl = response.body.trim().replaceAll('"', ''); // Clean up the URL string

        // Validate the cleaned URL format
        if (cleanedUrl.startsWith("http") &&
            (cleanedUrl.endsWith(".mp4") ||
                cleanedUrl.endsWith(".m3u8") ||
                cleanedUrl.contains(".cdn") ||
                cleanedUrl.contains(".vod."))) {
          print('Attempting to play video from cleaned URL: $cleanedUrl');
          return cleanedUrl; // Return the valid stream URL
        } else {
          throw Exception("Invalid video stream URL format received after cleaning for ID: $videoId. URL: $cleanedUrl"); // Error for invalid URL format
        }
      } else {
        throw Exception('Failed to get video URL. Status: ${response.statusCode}'); // Error for non-200 status
      }
    } catch (e) {
      throw Exception('Exception in getVideoStreamUrl for ID $videoId: $e'); // Catch and re-throw network/other errors
    }
  }

  // fetchLiveChannels: Fetches a list of live TV channels.
  Future<List<Video>> fetchLiveChannels() async {
    final response = await http.get(Uri.parse('$_baseUrl/av_tvchannels')); // API call for live channels

    if (response.statusCode == 200) { // Check for successful response
      final Map<String, dynamic> responseBody = json.decode(response.body); // Decode JSON response

      // Access the 'Channels' key from the live TV API response
      final List<dynamic>? liveChannelsData = responseBody['Channels'] as List<dynamic>?;

      if (liveChannelsData == null) {
        print('Live Channels API response "Channels" key is missing or null.');
        throw Exception('API response "Channels" key is missing or null.'); // Error if 'Channels' is missing
      }

      List<Video> liveChannels = []; // List to store parsed live channels
      for (var channelJson in liveChannelsData) { // Iterate through each channel JSON
        if (channelJson is Map<String, dynamic>) {
          try {
            // Map specific API keys to Video model properties
            final String id = channelJson['ChannelId']?.toString() ?? '';
            final String title = channelJson['ChannelName'] as String? ?? 'Untitled Live Channel';
            final String thumbnailUrl = channelJson['ChannelThumbnail'] as String? ?? '';
            final String? description = channelJson['ChannelDescription'] as String?;
            String streamUrl = (channelJson['ChannelURL'] as String? ?? '').trim().replaceAll('"', '');

            // Basic validation for essential channel data
            if (id.isEmpty || title.isEmpty || thumbnailUrl.isEmpty || !streamUrl.startsWith("http")) {
              print('Skipping malformed live channel due to missing essential data: ID=$id, Title=$title, StreamUrl=$streamUrl');
              continue; // Skip malformed entries
            }

            // Create a Video object for the live channel
            liveChannels.add(Video(
              id: id,
              title: title,
              thumbnailUrl: thumbnailUrl,
              description: description,
              streamUrl: streamUrl, // Assign the direct stream URL
            ));
          } catch (e) {
            print('Error parsing individual live channel JSON: $channelJson, Error: $e'); // Log parsing errors
          }
        }
      }
      return liveChannels; // Return the list of parsed live channels
    } else {
      throw Exception('Failed to load live channels: ${response.statusCode}'); // Throw error for non-200 status
    }
  }
}