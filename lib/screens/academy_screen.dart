import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';
import 'package:finanz/widgets/home/courses_section.dart';
import 'package:finanz/services/course_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AcademyScreen extends ConsumerWidget {
  const AcademyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courseService = ref.read(courseServiceProvider);
    return Scaffold(
      //  AppBar for consistency 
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
                'Academy',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0), 
              child: Text(
                '📖 Continua a studiare',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            CoursesSection(courses: courseService.getActiveCourses()),
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),
              child: Text(
                '🤓 Potrebbe interessarti',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            CoursesSection(courses: courseService.getRecommendedCourses()),
          ],
        ),
      ),
    );
  }
}