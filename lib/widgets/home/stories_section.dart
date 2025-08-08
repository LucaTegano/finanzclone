import 'package:flutter/material.dart';
import 'package:finanz/widgets/story_widget.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          StoryWidget(title: 'Weekly Recap', icon: Icons.calendar_today),
          StoryWidget(title: 'Curiosità', icon: Icons.search),
          StoryWidget(title: 'Daily Boost', icon: Icons.flash_on),
          StoryWidget(title: 'Daily News', icon: Icons.article),
        ],
      ),
    );
  }
}
