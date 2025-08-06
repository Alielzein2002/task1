import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../main.dart';


class LanguageSwitcherButton extends StatelessWidget {
  const LanguageSwitcherButton({super.key});

  @override
  Widget build(BuildContext context) {
    final languageManager = Provider.of<LanguageManager>(context);

    return DropdownButton<Locale>(
      underline: const SizedBox.shrink(),
      icon: const Icon(Icons.language),
      iconEnabledColor: Theme.of(context).appBarTheme.foregroundColor, // This ensures the icon is visible
      value: languageManager.locale,
      onChanged: (Locale? newLocale) {
        if (newLocale != null) {
          languageManager.setLocale(newLocale);
        }
      },
      items: [
        DropdownMenuItem(
          value: const Locale('en'),
          child: Text('English', style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
        ),
        DropdownMenuItem(
          value: const Locale('ar'),
          child: Text('العربية', style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
        ),
        DropdownMenuItem(
          value: const Locale('fr'),
          child: Text('Français', style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
        ),
      ],
    );
  }
}