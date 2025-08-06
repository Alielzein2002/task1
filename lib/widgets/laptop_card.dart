// lib/widgets/laptop_card.dart
import 'package:flutter/material.dart';
import 'custom_elevated_button.dart';
import '../app_localizations.dart';

class LaptopCard extends StatefulWidget {
  final Map<String, String> laptop;

  const LaptopCard({super.key, required this.laptop});

  @override
  State<LaptopCard> createState() => _LaptopCardState();
}

class _LaptopCardState extends State<LaptopCard> {
  bool _expanded = false; // Manages the expanded state for the details section.

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    //  Get the current language code
    final String currentLang = Localizations.localeOf(context).languageCode;
    //  Dynamically create the key for the info text
    final String infoKey = 'info_$currentLang';
    
    return Card(
      color: theme.cardColor,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      elevation: 10,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network( // Displays the laptop image from a URL.
              widget.laptop['image']!,
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container( // Shows an icon if the image fails to load.
                width: double.infinity,
                height: 200,
                color: theme.cardColor,
                child: Center(
                  child: Icon(
                    Icons.broken_image,
                    color: theme.primaryColor,
                    size: 50,
                  ),
                ),
              ),
              loadingBuilder: (context, child, loadingProgress) { // Shows a loading spinner while the image loads.
                if (loadingProgress == null) return child;
                return Container(
                  width: double.infinity,
                  height: 200,
                  color: theme.cardColor,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: theme.primaryColor,
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.laptop['name']!, // Displays the laptop's name.
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Montserrat',
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${localizations.priceLabel!} ${widget.laptop['price']!}', // Displays the localized price.
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: theme.primaryColor,
                  ),
                ),
                const SizedBox(height: 12),
                CustomElevatedButton(
                  onPressed: () => setState(() => _expanded = !_expanded), // Toggles the expanded state.
                  text: _expanded ? localizations.hideDetails! : localizations.moreInformation!, // Toggles button text.
                  icon: _expanded ? Icons.expand_less : Icons.expand_more, // Toggles button icon.
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                AnimatedCrossFade( // Animates the transition when showing/hiding details.
                  firstChild: Container(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      widget.laptop[infoKey]!, // Displays localized details based on the dynamic key.
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 16,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                  ),
                  crossFadeState: _expanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 300),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}