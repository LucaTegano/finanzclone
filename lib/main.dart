import 'package:flutter/material.dart';
import 'package:finanz/screens/home_screen.dart';
import 'package:finanz/screens/academy_screen.dart';
import 'package:finanz/screens/ai_screen.dart';
import 'package:finanz/screens/corsi_screen.dart';
import 'package:finanz/screens/shopping_screen.dart';
import 'package:finanz/screens/splash_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
void main() {
  runApp(const ProviderScope(child: FinanzApp()));
}

class FinanzApp extends StatelessWidget {
  const FinanzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Finanz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black),
          bodyMedium: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    AcademyScreen(),
    AiScreen(),
    CorsiScreen(),
    ShoppingScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, int index) {
    // AI Screen (index 2) always has the gradient
    if (index == 2) {
      return BottomNavigationBarItem(
        icon: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [const Color.fromARGB(255, 0, 99, 5), const Color.fromARGB(158, 1, 113, 3)],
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
    bool isSelected = _selectedIndex == index;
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
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: [
          _buildNavItem(Icons.home_outlined, 0),
          _buildNavItem(Icons.book_outlined, 1),
          _buildNavItem(Icons.auto_awesome, 2),
          _buildNavItem(Icons.video_collection_outlined, 3),
          _buildNavItem(Icons.shopping_cart_outlined, 4),
        ],
      ),
    );
  }
}