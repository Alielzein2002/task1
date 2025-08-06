import 'package:flutter/material.dart';
import 'custom_text_field.dart';
import 'custom_elevated_button.dart';
import '../app_localizations.dart'; // NEW: Import AppLocalizations

class RegisterView extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final VoidCallback onRegisterPressed;
  final VoidCallback onSwitchToLogin;
  final String errorMessage;

  const RegisterView({
    super.key,
    required this.formKey, // Key for form validation.
    required this.usernameController, // Controller for the username text field.
    required this.passwordController, // Controller for the password text field.
    required this.confirmPasswordController, // Controller for password confirmation.
    required this.onRegisterPressed, // Callback for the register button.
    required this.onSwitchToLogin, // Callback to switch to the login view.
    required this.errorMessage, // Error message to display.
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!; // Gets localized strings.

    return Form(
      key: formKey, // Associates the key with the form.
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.person_add,
            size: 100,
            color: theme.primaryColor,
          ),
          const SizedBox(height: 40),
          CustomTextField(
            controller: usernameController,
            // NEW: Localized label and hint text
            labelText: localizations.usernameHint!,
            hintText: localizations.usernameHint!,
            prefixIcon: Icons.person,
            validator: (value) { // Validates if the username is empty.
              if (value == null || value.isEmpty) {
                // NEW: Localized validator message
                return localizations.usernameRequired!;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            controller: passwordController,
            // NEW: Localized label and hint text
            labelText: localizations.passwordHint!,
            hintText: localizations.passwordHint!,
            obscureText: true,
            prefixIcon: Icons.lock,
            validator: (value) { // Validates if the password is too short.
              if (value == null || value.isEmpty || value.length < 6) {
                // NEW: Localized validator message
                return localizations.passwordTooShort!;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          CustomTextField(
            controller: confirmPasswordController,
            // NEW: Localized label and hint text
            labelText: localizations.confirmPasswordHint!,
            hintText: localizations.confirmPasswordHint!,
            obscureText: true,
            prefixIcon: Icons.lock,
            validator: (value) { // Validates if passwords match.
              if (value != passwordController.text) {
                // NEW: Localized validator message
                return localizations.passwordsDoNotMatch!;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          if (errorMessage.isNotEmpty) // Conditionally displays an error message.
            Text(
              errorMessage,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          const SizedBox(height: 20),
          CustomElevatedButton(
            onPressed: onRegisterPressed, // Calls the registration callback.
            // NEW: Localized button text
            text: localizations.registerButton!,
            icon: Icons.person_add,
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: onSwitchToLogin, // Calls the switch-to-login callback.
            child: Text(
              // NEW: Localized button text
              localizations.haveAccount!,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}