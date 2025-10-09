import 'package:finanz/screens/academy_screen.dart';
import 'package:finanz/screens/ai_screen.dart';
import 'package:finanz/screens/corsi_screen.dart';
import 'package:finanz/screens/home_screen.dart';
import 'package:finanz/screens/shopping_screen.dart';
import 'package:flutter/material.dart';
import 'package:finanz/providers/main_screen_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    AcademyScreen(),
    AiScreen(),
    CorsiScreen(),
    ShoppingScreen(),
  ];

  BottomNavigationBarItem _buildNavItem(IconData icon, int index, WidgetRef ref) {
    final selectedIndex = ref.watch(mainScreenSelectedIndexProvider);
    
    // AI Screen (index 2) always has the gradient
    if (index == 2) {
      return BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                const Color.fromARGB(255, 0, 99, 5),
                const Color.fromARGB(158, 1, 113, 3)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        label: '',
      );
    }

    // Other screens
    bool isSelected = selectedIndex == index;
    return BottomNavigationBarItem(
      icon: isSelected
          ? Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(255, 88, 210, 0),
              ),
              child: Icon(icon, color: Colors.black),
            )
          : Icon(icon, color: Colors.grey),
      label: '',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(mainScreenSelectedIndexProvider);

    void _onItemTapped(int index) {
      ref.read(mainScreenSelectedIndexProvider.notifier).state = index;
    }

    return Scaffold(
      body: _widgetOptions.elementAt(selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          _buildNavItem(Icons.home_outlined, 0, ref),
          _buildNavItem(Icons.book_outlined, 1, ref),
          _buildNavItem(Icons.auto_awesome, 2, ref),
          _buildNavItem(Icons.video_collection_outlined, 3, ref),
          _buildNavItem(Icons.shopping_cart_outlined, 4, ref),
        ],
      ),
    );
  }
}
