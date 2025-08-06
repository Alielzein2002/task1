// lib/screens/categories_screen.dart

import 'package:flutter/material.dart';
import 'package:task1/widgets/category_tile.dart';
import 'package:task1/widgets/banner_ad_page.dart';
import 'package:task1/widgets/custom_app_bar.dart'; // Import CustomAppBar
import 'package:task1/widgets/custom_background.dart'; // Import CustomBackground
import 'package:task1/widgets/theme_switcher_button.dart'; // Import ThemeSwitcherButton
import '../widgets/language_switcher_button.dart'; // NEW: Import the language switcher
import '../app_localizations.dart'; // NEW: Import the localization file


class _CategoryItem {
  final String name;
  final IconData icon;
  final String routeName; // Added routeName to navigate easily

  const _CategoryItem({required this.name, required this.icon, required this.routeName});
}

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    // NEW: Initialize categories list inside build method to access localizations
    final List<_CategoryItem> categories = [
      _CategoryItem(name: localizations.moviesCategory!, icon: Icons.movie_filter, routeName: '/movies'),
      _CategoryItem(name: localizations.technologyCategory!, icon: Icons.devices, routeName: '/technology'),
      _CategoryItem(name: localizations.foodCategory!, icon: Icons.fastfood, routeName: '/food'),
      _CategoryItem(name: localizations.liveCategory!, icon: Icons.live_tv, routeName: '/live'),
    ];

    return Scaffold(
      appBar: CustomAppBar(
        // NEW: Localized AppBar title
        title: localizations.categoriesTitle!,
        automaticallyImplyLeading: false,
        actions: [ // NEW: Removed 'const' here and added LanguageSwitcherButton
          const LanguageSwitcherButton(),
          const ThemeSwitcherButton(),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomBackground(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: categories.length, // Use the non-const 'categories' list
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                ),
                itemBuilder: (context, index) {
                  final _CategoryItem categoryItem = categories[index];
                  return CategoryTile(
                    categoryName: categoryItem.name,
                    icon: categoryItem.icon,
                    // NEW: Added onTap callback for navigation
                    onTap: () {
                      Navigator.pushNamed(context, categoryItem.routeName);
                    },
                  );
                },
              ),
            ),
          ),
          const BannerAdContainer(),
        ],
      ),
    );
  }
}