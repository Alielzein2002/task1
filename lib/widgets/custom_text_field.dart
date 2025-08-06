import 'package:flutter/material.dart';

/// A customizable text input field.
/// This widget provides a consistent look and feel for all text fields in the app.
class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller, // Manages the text input.
    required this.labelText, // Text displayed as a label.
    this.hintText, // Placeholder text inside the field.
    this.obscureText = false, // Hides text (e.g., for passwords).
    this.keyboardType, // Sets the keyboard type (e.g., number, email).
    this.prefixIcon, // Icon at the beginning of the input.
    this.suffixIcon, // Icon at the end of the input.
    this.validator, // Function to validate user input.
  });

  final TextEditingController controller;
  final String labelText;
  final String? hintText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    // Get the current theme to use its colors and text styles
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      // Use theme's text color for input
      style: TextStyle(color: theme.textTheme.bodyLarge?.color),
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        // Use theme's text color for label
        labelStyle: TextStyle(color: theme.textTheme.bodyMedium?.color),
        // Use theme's hint color for hint text
        hintStyle: TextStyle(color: theme.hintColor),
        // Use theme's icon color for prefix icon
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: theme.iconTheme.color) : null,
        // Use theme's icon color for suffix icon
        suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: theme.iconTheme.color) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // Use a subtle color from the theme for the enabled border
          borderSide: BorderSide(color: theme.dividerColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          // Use theme's primary color for the focused border
          borderSide: BorderSide(color: theme.primaryColor, width: 2),
        ),
        filled: true,
        // Adjust fill color based on theme brightness
        fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade200.withOpacity(0.8),
        contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
      ),
      validator: validator,
    );
  }
}