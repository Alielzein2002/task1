// lib/widgets/custom_search_app_bar.dart
import 'package:flutter/material.dart';
import 'package:task1/widgets/custom_text_field.dart';
import 'package:task1/widgets/theme_switcher_button.dart';

class CustomSearchAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final TextEditingController searchController;
  final VoidCallback onFilterPressed;
  final VoidCallback? onBackButtonPressed;
  final String searchHintText; // NEW: Added searchHintText parameter

  const CustomSearchAppBar({
    super.key,
    required this.title,
    required this.searchController,
    required this.onFilterPressed,
    required this.searchHintText, // NEW: searchHintText is now required
    this.onBackButtonPressed, required List<StatelessWidget> actions,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 60.0);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          color: theme.primaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 32,
          fontFamily: 'Garamond',
        ),
      ),
      centerTitle: true,
      backgroundColor: theme.appBarTheme.backgroundColor,
      elevation: 0,
      leading: onBackButtonPressed != null
          ? IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: theme.appBarTheme.foregroundColor,
              ),
              onPressed: onBackButtonPressed,
            )
          : null,
      actions: [
        IconButton(
          icon: Icon(Icons.filter_list),
          color: theme.appBarTheme.foregroundColor,
          onPressed: onFilterPressed,
        ),
        const ThemeSwitcherButton(),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(60.0),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: CustomTextField(
            controller: searchController,
            // NEW: Using the searchHintText parameter
            hintText: searchHintText,
            prefixIcon: Icons.search,
            labelText: '',
          ),
        ),
      ),
    );
  }
}