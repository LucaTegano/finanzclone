import 'package:flutter_riverpod/flutter_riverpod.dart';

final mainScreenSelectedIndexProvider = StateProvider<int>((ref) {
  return 0; // Default to home screen
});