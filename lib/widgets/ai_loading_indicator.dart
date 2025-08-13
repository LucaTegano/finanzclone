// lib/widgets/ai_loading_indicator.dart
import 'package:flutter/material.dart';

class AiLoadingIndicator extends StatefulWidget {
  const AiLoadingIndicator({super.key});

  @override
  State<AiLoadingIndicator> createState() => _AiLoadingIndicatorState();
}

class _AiLoadingIndicatorState extends State<AiLoadingIndicator>
    with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true); // Make the animation go back and forth
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildDot(int index) {
    // Define the colors for the animation
    final inactiveColor = Theme.of(context).colorScheme.onSurface.withOpacity(1);
    final activeColor = Color.fromARGB(255, 116, 115, 115);

    // Create a staggered Color animation for each dot
    final colorAnimation = ColorTween(
      begin: inactiveColor,
      end: activeColor,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        // The interval creates the "wave" effect across the dots
        curve: Interval(0.01 * index, 0.75 + 0.1 * index, curve: Curves.easeInOut),
      ),
    );

    // AnimatedBuilder is the efficient way to apply an animation
    // to a widget's properties, like color.
    return AnimatedBuilder(
      animation: colorAnimation,
      builder: (context, child) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            // Use the current value of the color animation
            color: colorAnimation.value,
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
      child: Row(
        children: [
          Icon(
            Icons.smart_toy_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          _buildDot(0),
          const SizedBox(width: 4),
          _buildDot(1),
          const SizedBox(width: 4),
          _buildDot(2),
        ],
      ),
    );
  }
}