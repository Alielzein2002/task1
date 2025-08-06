// lib/widgets/filter_modal_sheet.dart
import 'package:flutter/material.dart';
import 'custom_elevated_button.dart';
import '../app_localizations.dart';

// A modal bottom sheet for filtering options.
class FilterModalSheet extends StatefulWidget {
  final Set<String> initialFilters; // The filters selected before opening the sheet.
  final Function(Set<String>) onApply; // A callback to return the final selected filters.

  const FilterModalSheet({
    super.key,
    required this.initialFilters,
    required this.onApply,
  });

  @override
  State<FilterModalSheet> createState() => _FilterModalSheetState();
}

class _FilterModalSheetState extends State<FilterModalSheet> {
  late Set<String> _selectedFilters; // Holds the currently selected filters.
  final List<String> allTypes = ['Gaming', 'Work', 'Ultrabook']; // The list of filter keys.

  @override
  void initState() {
    super.initState();
    _selectedFilters = Set.from(widget.initialFilters); // Initializes the filters from the parent widget.
  }

  // A helper function to get the localized name for each filter type.
  String _getLocalizedTypeName(String type, AppLocalizations localizations) {
    switch (type) {
      case 'Gaming':
        return localizations.gamingType!;
      case 'Work':
        return localizations.workType!;
      case 'Ultrabook':
        return localizations.ultrabookType!;
      default:
        return type;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: theme.bottomSheetTheme.backgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25.0)),
      ),
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            localizations.filterByTitle!, // Localized title for the sheet.
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 10.0,
            runSpacing: 10.0,
            children: [
              _buildChip( // The 'All' chip to clear filters.
                localizations.filterChipAll!,
                'All',
                _selectedFilters.isEmpty,
              ),
              ...allTypes.map( // Maps the list of types to a list of filter chips.
                (type) => _buildChip(
                  _getLocalizedTypeName(type, localizations), // Gets the localized name.
                  type,
                  _selectedFilters.contains(type),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Center(
            child: CustomElevatedButton(
              onPressed: () {
                widget.onApply(_selectedFilters); // Calls the apply callback with the selected filters.
                Navigator.pop(context); // Closes the modal sheet.
              },
              text: localizations.applyFilters!, // Localized button text.
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, String value, bool isSelected) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return ChoiceChip( // A chip widget that can be selected.
      label: Text(label),
      selected: isSelected,
      selectedColor: theme.primaryColor,
      backgroundColor: isDark ? Colors.grey.shade700 : theme.cardColor,
      labelStyle: TextStyle(
        color: isSelected ? theme.colorScheme.onPrimary : theme.textTheme.bodyMedium?.color,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      onSelected: (selected) { // Logic to add or remove filters from the set.
        setState(() {
          if (value == 'All') {
            _selectedFilters.clear();
          } else if (selected) {
            _selectedFilters.add(value);
          } else {
            _selectedFilters.remove(value);
          }
        });
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? theme.primaryColor : theme.dividerColor,
          width: 1.5,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    );
  }
}