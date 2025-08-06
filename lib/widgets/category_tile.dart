// lib/widgets/category_tile.dart
import 'package:flutter/material.dart';

class CategoryTile extends StatelessWidget {
  final String categoryName;
  final IconData icon;
  final VoidCallback? onTap; // NEW: The onTap callback is now a parameter

  const CategoryTile({
    super.key,
    required this.categoryName,
    required this.icon,
    this.onTap, 
  });

  @override
  Widget build(BuildContext context) {
    // Get the current theme to use its colors
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap, // Use the onTap callback from the constructor
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        color: theme.cardColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 50,
              color: theme.primaryColor,
            ),
            const SizedBox(height: 10),
            Text(
              categoryName,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                fontFamily: 'Montserrat',
                letterSpacing: 0.5,
                shadows: [
                  Shadow(
                    blurRadius: 2.0,
                    color: Colors.black.withAlpha((255 * 0.3).round()),
                    offset: const Offset(1, 1),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}