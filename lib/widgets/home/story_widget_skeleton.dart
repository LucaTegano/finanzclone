import 'package:flutter/material.dart';
import 'package:finanz/widgets/skeleton.dart';

class StoryWidgetSkeleton extends StatelessWidget {
  const StoryWidgetSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Skeleton(height: 60, width: 60, shape: BoxShape.circle),
          SizedBox(height: 4),
          Skeleton(height: 12, width: 50),
        ],
      ),
    );
  }
}
