import 'package:flutter/material.dart';

// A reusable container with a consistent gradient background.
class CustomBackground extends StatelessWidget {
  final Widget child; // The content to be placed on top of the background.

  const CustomBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    // Determine if the current theme is dark
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient( // Creates a gradient background.
          // Use dark colors for the dark theme, and light colors for the light theme
          colors: isDark
              ? [Colors.black, Colors.grey.shade900]
              : [Colors.white, Colors.grey.shade200],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: child,
    );
  }
}