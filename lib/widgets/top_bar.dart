import 'package:finanz/screens/account_screen.dart';
import 'package:flutter/material.dart';
import 'package:finanz/services/user_service.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final UserService _userService = UserService();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Container for 'lives'
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            decoration: BoxDecoration(
              // Creates the black border
              border: Border.all(color: Colors.black, width: 1.5),
              // Creates the rounded corners
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Row(
              children: [
                Text(
                  _userService.getUserLives().toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(width: 4),
                const Text('❤️', style: TextStyle(fontSize: 24)),
              ],
            ),
          ),

          const SizedBox(width: 12), // Spacing between the containers

          // Container for 'kiwi points'
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black, width: 1.5),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Row(
              children: [
                Text(
                  _userService.getUserKiwiPoints().toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(width: 4),
                const Text('🥝', style: TextStyle(fontSize: 24)),
              ],
            ),
          ),

          const SizedBox(width: 12), // Spacing between items

          // The user account icon remains unchanged
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AccountScreen()),
              );
            },
            child: const CircleAvatar(
              backgroundColor: Color.fromARGB(255, 233, 233, 233),
              child: Icon(Icons.person_outline, color: Color.fromARGB(255, 0, 0, 0)),
            ),
          ),
        ],
      ),
    );
  }
}