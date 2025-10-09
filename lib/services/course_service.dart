import 'package:finanz/models/course.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CourseService {
  final List<Course> _activeCourses = [
    Course(title: 'Introduzione agli Investimenti', progress: 0.7),
    Course(title: 'Analisi di Mercato', progress: 0.4),
    Course(title: 'Valutazione di Azioni', progress: 0.7),
    Course(title: 'Valutazione di Obbligazioni', progress: 0.4),
    Course(title: 'Valutazione di Criptovalute', progress: 0.7),
  ];

  final List<Course> _recommendedCourses = [
    Course(title: 'Criptovalute 101', progress: 0.0),
    Course(title: 'Strategie di Trading Avanzate', progress: 0.0),
    Course(title: 'Finanza Personale per Millennial', progress: 0.0),
  ];

  List<Course> getActiveCourses() {
    return _activeCourses;
  }

  List<Course> getRecommendedCourses() {
    return _recommendedCourses;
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

// Provide CourseService as a singleton
final courseServiceProvider = Provider<CourseService>((ref) {
  return CourseService();
});
