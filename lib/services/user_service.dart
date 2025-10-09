import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserService {
  String getUserName() {
    return 'Andrea';
  }

  int getUserLives() {
    return 5;
  }

  int getUserKiwiPoints() {
    return 120;
  }
}

// Provide UserService as a singleton
final userServiceProvider = Provider<UserService>((ref) {
  return UserService();
});
