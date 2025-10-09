// lib/screens/shopping_screen.dart

import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        titleSpacing: 0.0, 
        title: const TopBar(),
      ),
      body: const SafeArea(
        child: Center(
          child: Text(
            'Coming soon...',
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}