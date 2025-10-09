// lib/screens/corsi_screen.dart

import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';
import 'package:finanz/services/video_service.dart';
import 'package:finanz/widgets/video_section_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CorsiScreen extends ConsumerWidget {
  const CorsiScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final videoService = ref.read(videoServiceProvider);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        titleSpacing: 0.0,
        title: const TopBar(),
      ),
      body: SafeArea(
        child: ListView(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Corsi',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            ...videoService.getVideoSections().map((section) {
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