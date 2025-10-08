import 'package:flutter/material.dart';
import 'package:finanz/widgets/home/story_widget_skeleton.dart';

class StoriesSectionSkeleton extends StatelessWidget {
  const StoriesSectionSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 4, // Display 4 skeleton stories
        itemBuilder: (context, index) {
          return const StoryWidgetSkeleton();
        },
      ),
    );
  }
}
