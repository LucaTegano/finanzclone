import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';
import 'package:finanz/services/video_service.dart';
import 'package:finanz/widgets/video_section_widget.dart';

class CorsiScreen extends StatelessWidget {
  const CorsiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final VideoService _videoService = VideoService();
    return Scaffold(
      // --- Add AppBar here ---
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const TopBar(),
      ),
      body: SafeArea(
        child: ListView(
          children: [
            // --- TopBar REMOVED from here ---
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Corsi',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
                        ..._videoService.getVideoSections().map((section) {
              return VideoSectionWidget(
                title: section.title,
                videos: section.videos,
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
