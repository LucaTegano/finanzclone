import 'package:finanz/models/course.dart';
import 'package:finanz/services/course_service.dart';
import 'package:finanz/services/user_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final homeScreenDataProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  final courseService = ref.read(courseServiceProvider);
  final userService = ref.read(userServiceProvider);

  // Simulate network delay
  await Future.delayed(const Duration(seconds: 2));

  final topCourse = courseService.getTopCourse();
  final otherCourses = courseService.getOtherCourses();
  final userName = userService.getUserName();

  return {
    'topCourse': topCourse,
    'otherCourses': otherCourses,
    'userName': userName,
  };
});
