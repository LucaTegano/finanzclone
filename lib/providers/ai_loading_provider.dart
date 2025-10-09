import 'package:flutter_riverpod/flutter_riverpod.dart';

// This provider will manage the AI loading state, but the actual animation widget
// still needs to be a StatefulWidget since it requires TickerProvider
final aiLoadingStateProvider = StateProvider<bool>((ref) {
  return false;
});

// Provider for the animation controller state
final aiLoadingAnimationProvider = StateProvider<double>((ref) {
  return 0.0;
});