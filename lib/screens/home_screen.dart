import 'package:finanz/widgets/home/courses_section.dart';
import 'package:finanz/widgets/home/home_header.dart';
import 'package:finanz/widgets/home/section_title.dart';
import 'package:finanz/widgets/home/stories_section.dart';
import 'package:finanz/widgets/home/subscribe_button.dart';
import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';
import 'package:finanz/services/course_service.dart';
import 'package:finanz/widgets/course_card.dart';
import 'package:finanz/services/user_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CourseService courseService = CourseService();
    final UserService userService = UserService();
    final topCourse = courseService.getTopCourse();
    final otherCourses = courseService.getOtherCourses();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // Prevents default back button
        title: const TopBar(),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            ListView(
              children: [
                const StoriesSection(),
                HomeHeader(userName: userService.getUserName()),
                const SectionTitle(title: 'Continua a studiare'),
                CourseCard(
                  height: 240,
                  title: topCourse.title,
                  progress: topCourse.progress,
                ),
                const SectionTitle(title: 'Potrebbe interessarti'),
                CoursesSection(courses: otherCourses),
                const SizedBox(height: 80), // Space for the button
              ],
            ),
            const SubscribeButton(),
          ],
        ),
      ),
    );
  }
}

