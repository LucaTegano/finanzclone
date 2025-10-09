import 'package:finanz/models/video.dart';
import 'package:finanz/models/video_section.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VideoService {
  final List<VideoSection> _videoSections = [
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

  List<VideoSection> getVideoSections() {
    return _videoSections;
  }
}

// Provide VideoService as a singleton
final videoServiceProvider = Provider<VideoService>((ref) {
  return VideoService();
});
