import 'package:flutter/material.dart';

// A reusable app bar with consistent styling.
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackButtonPressed;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;

  const CustomAppBar({
    super.key,
    required this.title,
    this.onBackButtonPressed,
    this.actions,
    this.automaticallyImplyLeading = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    // Get the current theme to access colors and styles
    final theme = Theme.of(context);

    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          // Use the primary color from the theme for the title
          color: theme.primaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 32,
          fontFamily: 'Garamond',
        ),
      ),
      // Use the AppBar background color from the theme
      backgroundColor: theme.appBarTheme.backgroundColor,
      elevation: 0,
      centerTitle: true,
      leading: onBackButtonPressed != null
          ? IconButton(
              icon: Icon(
                Icons.arrow_back,
                // Use the AppBar foreground color from the theme for the icon
                color: theme.appBarTheme.foregroundColor,
              ),
              onPressed: onBackButtonPressed,
            )
          : (automaticallyImplyLeading ? null : const SizedBox.shrink()),
      actions: actions,
      automaticallyImplyLeading: automaticallyImplyLeading,
    );
  }
}