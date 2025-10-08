import 'package:flutter/material.dart';
import 'package:finanz/widgets/home/course_card_skeleton.dart';

class CoursesSectionSkeleton extends StatelessWidget {
  const CoursesSectionSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3, // Display 3 skeleton cards
        itemBuilder: (context, index) {
          return const CourseCardSkeleton(
            width: 250,
          );
        },
      ),
    );
  }
}
