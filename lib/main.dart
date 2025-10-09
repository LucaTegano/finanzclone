import 'package:finanz/main_screen.dart';
import 'package:finanz/providers/theme_provider.dart';
import 'package:finanz/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:finanz/screens/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: FinanzApp()));
}

class FinanzApp extends ConsumerWidget {
  const FinanzApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeNotifierProvider);

    return MaterialApp(
      title: 'Finanz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: const SplashScreen(),
    );
  }
}