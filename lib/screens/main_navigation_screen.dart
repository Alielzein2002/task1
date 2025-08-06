// lib/screens/main_navigation_screen.dart
import 'package:flutter/material.dart';
import 'categories_screen.dart';
import 'favourites_screen.dart';
import 'profile_screen.dart';
import '../app_localizations.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const CategoriesScreen(),
    const FavouritesScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: theme.bottomNavigationBarTheme.backgroundColor,
        selectedItemColor: theme.bottomNavigationBarTheme.selectedItemColor,
        unselectedItemColor: theme.bottomNavigationBarTheme.unselectedItemColor,
        type: BottomNavigationBarType.fixed,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: localizations.home!, // CORRECTED: Using the getter
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.favorite),
            label: localizations.favoritesTitle!, // CORRECTED: Using the getter
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: localizations.profile!, // CORRECTED: Using the getter
          ),
        ],
      ),
    );
  }
}