import 'package:finanz/models/app_data.dart';
import 'package:flutter/material.dart';
import 'package:finanz/widgets/course_card.dart';

class CoursesSection extends StatelessWidget {
  final List<Course> courses;

  const CoursesSection({super.key, required this.courses});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return CourseCard(
            title: course.title,
            progress: course.progress,
            width: 250,
          );
        },
      ),
    );
  }
}
