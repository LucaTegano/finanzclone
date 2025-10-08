import 'package:finanz/providers/home_screen_provider.dart';
import 'package:finanz/widgets/home/courses_section.dart';
import 'package:finanz/widgets/home/courses_section_skeleton.dart';
import 'package:finanz/widgets/home/home_header.dart';
import 'package:finanz/widgets/home/home_header_skeleton.dart';
import 'package:finanz/widgets/home/section_title.dart';
import 'package:finanz/widgets/home/stories_section.dart';
import 'package:finanz/widgets/home/stories_section_skeleton.dart';
import 'package:finanz/widgets/home/subscribe_button.dart';
import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';
import 'package:finanz/models/app_data.dart';
import 'package:finanz/widgets/course_card.dart';
import 'package:finanz/widgets/home/course_card_skeleton.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeDataAsync = ref.watch(homeScreenDataProvider);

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
            homeDataAsync.when(
              loading: () => ListView(
                children: const [
                  StoriesSectionSkeleton(),
                  HomeHeaderSkeleton(),
                  SectionTitle(title: 'Continua a studiare'),
                  CourseCardSkeleton(height: 240),
                  SectionTitle(title: 'Potrebbe interessarti'),
                  CoursesSectionSkeleton(),
                  SizedBox(height: 80), // Space for the button
                ],
              ),
              error: (err, stack) => Center(child: Text('Error: $err')),
              data: (data) {
                final topCourse = data['topCourse'] as Course;
                final otherCourses = data['otherCourses'] as List<Course>;
                final userName = data['userName'] as String;

                return ListView(
                  children: [
                    const StoriesSection(),
                    HomeHeader(userName: userName),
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
                );
              },
            ),
            const SubscribeButton(),
          ],
        ),
      ),
    );
  }
}