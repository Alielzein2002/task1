import 'package:flutter/material.dart';

// A customizable elevated button.
class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.onPressed, // What happens when the button is tapped.
    required this.text, // The text to display on the button.
    this.icon, // An optional icon to show next to the text.
    this.backgroundColor, // Custom background color. Defaults to a specific red.
    this.foregroundColor, // Custom text/icon color. Defaults to white.
    this.padding = const EdgeInsets.symmetric(horizontal: 30, vertical: 15), // Button padding.
    this.borderRadius = 10.0, // Corner roundness.
  });

  final VoidCallback onPressed;
  final String text;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsetsGeometry padding;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    // Get the current theme to use its colors
    final theme = Theme.of(context);

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        // Use custom color or the theme's primary color as the default
        backgroundColor: backgroundColor ?? theme.primaryColor,
        // Use custom color or the theme's onPrimary color as the default
        foregroundColor: foregroundColor ?? theme.colorScheme.onPrimary,
        padding: padding,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        elevation: 5,
        textStyle: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon),
            const SizedBox(width: 8),
          ],
          Text(text),
        ],
      ),
    );
  }
}