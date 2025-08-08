import 'package:flutter/material.dart';
import 'package:finanz/models/app_data.dart';
import 'package:finanz/widgets/video_card.dart';

class VideoSectionWidget extends StatelessWidget {
  final String title;
  final List<Video> videos;

  const VideoSectionWidget({
    super.key,
    required this.title,
    required this.videos,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          ...videos.map((video) => VideoCard(
                thumbnailUrl: video.thumbnailUrl,
                title: video.title,
                description: video.description,
                professor: video.professor,
                profileImageUrl: video.profileImageUrl,
              )),
        ],
      ),
    );
  }
}
