
import 'package:flutter/material.dart';

class AiAppBar extends StatelessWidget implements PreferredSizeWidget {
  const AiAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      // The background color will come from the AppBarTheme in AppTheme
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.history), // Color will be handled by theme
            onPressed: () {
              // TODO: Implement history functionality
            },
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement PRO functionality
            },
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
            ),
            child: Ink(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color.fromARGB(255, 4, 148, 11), const Color.fromARGB(255, 0, 92, 5)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                alignment: Alignment.center,
                child: const Text(
                  'Sblocca Finanz PRO ✨',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline), // Color will be handled by theme
            onPressed: () {
              // TODO: Implement new chat functionality
            },
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
