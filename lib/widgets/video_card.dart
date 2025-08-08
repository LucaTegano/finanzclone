import 'package:flutter/material.dart';

class VideoCard extends StatelessWidget {
  final String thumbnailUrl;
  final String title;
  final String description;
  final String professor;
  final String profileImageUrl;


  const VideoCard({
    super.key,
    required this.thumbnailUrl,
    required this.title,
    required this.description,
    required this.professor,
    required this.profileImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    // *** FIX STARTS HERE ***
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(thumbnailUrl, width: double.infinity, height: 200, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(profileImageUrl),
                    ),
                    const SizedBox(width: 8),
                    Text(professor),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
    // *** FIX ENDS HERE ***
  }
}
