import 'package:finanz/screens/account_screen.dart';
import 'package:flutter/material.dart';
import 'package:finanz/services/user_service.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final UserService _userService = UserService();
    return Container(
      color: Theme.of(context).canvasColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
          // Container for 'lives'
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(20.0),
              color: Theme.of(context).cardColor,
            ),
            child: Row(
              children: [
                Text(
                  _userService.getUserLives().toString(),
                  style: Theme.of(context).textTheme.bodyMedium,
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
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(20.0),
              color: Theme.of(context).cardColor,
            ),
            child: Row(
              children: [
                Text(
                  _userService.getUserKiwiPoints().toString(),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(width: 4),
                const Text('🥝', style: TextStyle(fontSize: 24)),
              ],
            ),
          ),

          const SizedBox(width: 12), // Spacing between items

          // The user account icon
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AccountScreen()),
              );
            },
            child: CircleAvatar(
              backgroundColor: Theme.of(context).cardColor,
              child: Icon(
                Icons.person_outline,
                color: Theme.of(context).iconTheme.color,
              ),
            ),
          ),
        ],
      ),
    ),
  );
  }
}