import 'package:finanz/models/app_data.dart';

class CourseService {
  List<Course> getActiveCourses() {
    return AppData.activeCourses;
  }

  List<Course> getRecommendedCourses() {
    return AppData.recommendedCourses;
  }

  Course getTopCourse() {
    List<Course> courses = getActiveCourses();
    courses.sort((a, b) => b.progress.compareTo(a.progress));
    return courses.first;
  }

  List<Course> getOtherCourses() {
    List<Course> courses = getActiveCourses();
    courses.sort((a, b) => b.progress.compareTo(a.progress));
    return courses.skip(1).toList();
  }
}
