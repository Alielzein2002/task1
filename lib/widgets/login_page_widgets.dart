// lib/widgets/login_view.dart
import 'package:flutter/material.dart';
import 'custom_text_field.dart';
import 'custom_elevated_button.dart';
import '../app_localizations.dart'; // NEW: Import AppLocalizations

class LoginView extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final VoidCallback onLoginPressed;
  final VoidCallback onSwitchToRegister;
  final String errorMessage;

  const LoginView({
    super.key,
    required this.formKey,
    required this.usernameController,
    required this.passwordController,
    required this.onLoginPressed,
    required this.onSwitchToRegister,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!; // NEW: Get localizations instance

    return Form(
      key: formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lock_open,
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
            validator: (value) {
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
            validator: (value) {
              if (value == null || value.isEmpty) {
                // NEW: Localized validator message
                return localizations.passwordRequired!;
              }
              return null;
            },
          ),
          const SizedBox(height: 20),
          if (errorMessage.isNotEmpty)
            Text(
              errorMessage,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          const SizedBox(height: 20),
          CustomElevatedButton(
            onPressed: onLoginPressed,
            // NEW: Localized button text
            text: localizations.loginButton!,
            icon: Icons.login,
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: onSwitchToRegister,
            child: Text(
              // NEW: Localized button text
              localizations.noAccount!,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}