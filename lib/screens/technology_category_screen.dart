// lib/screens/technology_category_screen.dart
import 'package:flutter/material.dart';
import 'package:task1/data/laptop_data.dart';
import 'package:task1/widgets/laptop_card.dart';
import 'package:task1/widgets/custom_search_app_bar.dart';
import 'package:task1/widgets/custom_background.dart';
import 'package:task1/widgets/filter_modal_sheet.dart';
import 'package:task1/widgets/language_switcher_button.dart'; // NEW: Import language switcher
import 'package:task1/widgets/theme_switcher_button.dart'; // NEW: Import theme switcher
import '../app_localizations.dart';

class TechnologyCategoryScreen extends StatefulWidget {
  const TechnologyCategoryScreen({super.key});

  @override
  State<TechnologyCategoryScreen> createState() => _TechnologyCategoryScreenState();
}

class _TechnologyCategoryScreenState extends State<TechnologyCategoryScreen> {
  List<Map<String, String>> _filteredLaptops = [];
  String _searchQuery = '';
  Set<String> _selectedTypeFilters = {};

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredLaptops = allLaptopsData;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text;
      _applyFilters();
    });
  }

  void _applyFilters() {
    List<Map<String, String>> tempLaptops = allLaptopsData;

    if (_searchQuery.isNotEmpty) {
      tempLaptops = tempLaptops
          .where((laptop) =>
              laptop['name']!.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    if (_selectedTypeFilters.isNotEmpty) {
      tempLaptops = tempLaptops
          .where((laptop) => _selectedTypeFilters.contains(laptop['type']))
          .toList();
    }

    setState(() {
      _filteredLaptops = tempLaptops;
    });
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterModalSheet(
        initialFilters: _selectedTypeFilters,
        onApply: (newFilters) {
          setState(() {
            _selectedTypeFilters = newFilters;
            _applyFilters();
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomSearchAppBar(
        title: localizations.technologyCategory!,
        searchController: _searchController,
        onBackButtonPressed: () => Navigator.pop(context),
        onFilterPressed: _showFilterOptions,
        searchHintText: localizations.searchLaptopsHint!,
        // NEW: Add the language and theme buttons to the app bar actions
        actions: const [
          LanguageSwitcherButton(),
          ThemeSwitcherButton(),
        ],
      ),
      body: CustomBackground(
        child: _filteredLaptops.isEmpty
            ? Center(
                child: Text(
                  localizations.noLaptopsFound!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontSize: 18,
                  ),
                  textAlign: TextAlign.center,
                ),
              )
            : ListView.builder(
                itemCount: _filteredLaptops.length,
                itemBuilder: (context, index) => LaptopCard(laptop: _filteredLaptops[index]),
              ),
      ),
    );
  }
}