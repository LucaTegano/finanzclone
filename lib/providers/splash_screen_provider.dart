import 'package:flutter_riverpod/flutter_riverpod.dart';

final splashScreenTimerProvider = FutureProvider<void>((ref) async {
  // Simulate the same 1 second delay that was in the original splash screen
  await Future<void>.delayed(const Duration(seconds: 1));
});

final splashScreenNavigationProvider = StateProvider<bool>((ref) {
  return false; // Initially not navigated
});