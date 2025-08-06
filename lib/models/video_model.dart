// lib/models/video_model.dart

class Video {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String? description;
  final String? streamUrl; // Added for live streams

  Video({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    this.description,
    this.streamUrl, // Initialize streamUrl
  });

  factory Video.fromJson(Map<String, dynamic> json) {
    return Video(
      id: json['ID'].toString(),
      title: json['Title'] as String,
      thumbnailUrl: json['Thumbnail'] as String,
      description: json['Description'] as String?,
      streamUrl: json['StreamUrl'] as String?, // Parse StreamUrl for live channels
    );
  }
}