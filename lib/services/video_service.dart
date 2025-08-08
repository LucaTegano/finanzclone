import 'package:finanz/models/app_data.dart';

class VideoService {
  List<VideoSection> getVideoSections() {
    return AppData.videoSections;
  }
}
