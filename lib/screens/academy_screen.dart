import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';
import 'package:finanz/widgets/course_card.dart';
import 'package:finanz/services/course_service.dart';

class AcademyScreen extends StatelessWidget {
  const AcademyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CourseService _courseService = CourseService();
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            const TopBar(),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Academy',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                '📖 Continua a studiare',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            ..._courseService.getActiveCourses().map((course) => CourseCard(
                  title: course.title,
                  progress: course.progress,
                )),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                '🤓 Potrebbe interessarti',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            ..._courseService.getRecommendedCourses().map((course) => CourseCard(
                  title: course.title,
                  progress: course.progress,
                )),
          ],
        ),
      ),
    );
  }
}