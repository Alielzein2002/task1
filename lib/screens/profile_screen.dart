// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/favourites_controller.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_background.dart';
import '../widgets/theme_switcher_button.dart';
import '../widgets/language_switcher_button.dart';
import '../app_localizations.dart';
import '../widgets/custom_elevated_button.dart'; // Ensure CustomElevatedButton is imported

// A screen to display user profile information and actions.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Method to show a confirmation dialog for logging out.
  void _showLogoutConfirmationDialog(BuildContext context, FavouritesController controller) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: theme.cardColor,
          title: Text(
            localizations.confirmLogoutTitle!,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.textTheme.bodyLarge?.color,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            localizations.confirmLogoutContent!,
            style: theme.textTheme.bodyMedium,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog.
              },
              child: Text(
                localizations.noButton!,
                style: TextStyle(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog.
                controller.clearCurrentUser(); // Clear the user's login state.
                // Navigate to the login screen and remove all other routes.
                Navigator.of(context).pushNamedAndRemoveUntil(
                  '/login',
                  (Route<dynamic> route) => false,
                );
              },
              child: Text(
                localizations.yesButton!,
                style: TextStyle(
                  color: theme.colorScheme.secondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Access the FavouritesController to get the current user.
    final FavouritesController controller = Provider.of<FavouritesController>(context);
    final String? username = controller.currentUserId;
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: CustomAppBar(
        title: localizations.profile!,
        actions: const [
          LanguageSwitcherButton(),
          ThemeSwitcherButton(),
        ],
      ),
      body: CustomBackground(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                // Display a personalized welcome message.
                child: Text(
                  '${localizations.hiUser!} ${username ?? localizations.guest!}',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Display a circular avatar with a person icon.
              CircleAvatar(
                radius: 60,
                backgroundColor: theme.primaryColor,
                child: Icon(Icons.person, size: 80, color: theme.colorScheme.onPrimary),
              ),
              const SizedBox(height: 30),
              // Button to trigger "Edit Profile" action.
              CustomElevatedButton(
                text: localizations.editProfile!,
                icon: Icons.edit,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(localizations.editProfileSnackbar!),
                    ),
                  );
                },
              ),
              const SizedBox(height: 15),
              // Button to trigger "Change Password" action.
              CustomElevatedButton(
                text: localizations.changePassword!,
                icon: Icons.lock_reset,
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(localizations.changePasswordSnackbar!),
                    ),
                  );
                },
              ),
              const Spacer(),
              // Button to trigger the logout confirmation dialog.
              CustomElevatedButton(
                text: localizations.logout!,
                icon: Icons.logout,
                backgroundColor: theme.primaryColor,
                onPressed: () {
                  _showLogoutConfirmationDialog(context, controller);
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}