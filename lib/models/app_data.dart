// Models for data structures
class Course {
  final String title;
  final double progress;

  Course({required this.title, required this.progress});
}

class Video {
  final String thumbnailUrl;
  final String title;
  final String professor;
  final String description;
  final String profileImageUrl;

  Video({
    required this.thumbnailUrl,
    required this.title,
    required this.professor,
    required this.description,
    required this.profileImageUrl,
  });
}

class VideoSection {
  final String title;
  final List<Video> videos;

  VideoSection({required this.title, required this.videos});
}

// Hardcoded Data Constants

class AppData {
  // User Data
  static const String userName = 'Andrea';
  static const int userLives = 5;
  static const int userKiwiPoints = 120;

  // AI Data
  static const String aiResponse =
      'Questa è una risposta automatica. Come posso aiutarti con le tue finanze?';

  // Course Data
  static final List<Course> activeCourses = [
    Course(title: 'Introduzione agli Investimenti', progress: 0.7),
    Course(title: 'Analisi di Mercato', progress: 0.4),
    Course(title: 'Valutazione di Azioni', progress: 0.7),
    Course(title: 'Valutazione di Obbligazioni', progress: 0.4),
    Course(title: 'Valutazione di Criptovalute', progress: 0.7),

  ];

  static final List<Course> recommendedCourses = [
    Course(title: 'Criptovalute 101', progress: 0.0),
    Course(title: 'Strategie di Trading Avanzate', progress: 0.0),
    Course(title: 'Finanza Personale per Millennial', progress: 0.0),
  ];

  // Video/Corsi Data
  static final List<VideoSection> videoSections = [
    VideoSection(
      title: '💸 Primo investimento',
      videos: [
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Come Iniziare ad Investire',
          professor: 'Prof. Rossi',
          description: 'Un\'introduzione completa al mondo degli investimenti.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Azioni vs. Obbligazioni',
          professor: 'Prof. Bianchi',
          description: 'Scopri le differenze e i vantaggi di azioni e obbligazioni.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Come Iniziare ad Investire',
          professor: 'Prof. Rossi',
          description: 'Un\'introduzione completa al mondo degli investimenti.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Azioni vs. Obbligazioni',
          professor: 'Prof. Bianchi',
          description: 'Scopri le differenze e i vantaggi di azioni e obbligazioni.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
      ],
    ),
    VideoSection(
      title: '🌲 Investimenti alternativi e sostenibili',
      videos: [
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Investire in Green Economy',
          professor: 'Prof. Verdi',
          description: 'Un futuro sostenibile attraverso investimenti responsabili.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Il Futuro del FinTech',
          professor: 'Prof. Neri',
          description: 'Le nuove frontiere della finanza digitale.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Investire in Green Economy',
          professor: 'Prof. Verdi',
          description: 'Un futuro sostenibile attraverso investimenti responsabili.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Il Futuro del FinTech',
          professor: 'Prof. Neri',
          description: 'Le nuove frontiere della finanza digitale.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
      ],
    ),
    VideoSection(
      title: '🌍 Completa la tua formazione',
      videos: [
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Psicologia del Trading',
          professor: 'Prof. Gialli',
          description: 'La mente del trader: come dominare le emozioni.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Psicologia del Trading',
          professor: 'Prof. Gialli',
          description: 'La mente del trader: come dominare le emozioni.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Psicologia del Trading',
          professor: 'Prof. Gialli',
          description: 'La mente del trader: come dominare le emozioni.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
        Video(
          thumbnailUrl: 'assets/images/finanz.png',
          title: 'Psicologia del Trading',
          professor: 'Prof. Gialli',
          description: 'La mente del trader: come dominare le emozioni.',
          profileImageUrl: 'assets/images/finanz.png',
        ),
      ],
    ),
  ];
}