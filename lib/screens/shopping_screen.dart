import 'package:flutter/material.dart';
import 'package:finanz/widgets/top_bar.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TopBar(),
            Expanded(
              child: Center(
                child: Text(
                  'Coming soon...',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}