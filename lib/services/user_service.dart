import 'package:finanz/models/app_data.dart';

class UserService {
  String getUserName() {
    return AppData.userName;
  }

  int getUserLives() {
    return AppData.userLives;
  }

  int getUserKiwiPoints() {
    return AppData.userKiwiPoints;
  }
}
