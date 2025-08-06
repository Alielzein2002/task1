// lib/screens/login_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/favourites_controller.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_background.dart';
import '../widgets/login_page_widgets.dart';
import '../widgets/register_view.dart';
import '../widgets/theme_switcher_button.dart';
import '../widgets/language_switcher_button.dart';
import '../app_localizations.dart';


// Enum to manage the state of the form (login or register).
enum _FormType { login, register }

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controllers for text fields.
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final AuthService _authService = AuthService();
  
  String _errorMessage = '';
  _FormType _formType = _FormType.login;

  // Global key for form validation.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Handles user login logic.
  void _login() async {
    final localizations = AppLocalizations.of(context)!;
    if (_formKey.currentState!.validate()) {
      final username = _usernameController.text.trim();
      final password = _passwordController.text.trim();

      setState(() => _errorMessage = '');

      final userId = await _authService.login(username, password);

      if (userId != null) {
        Provider.of<FavouritesController>(context, listen: false).setCurrentUser(userId);
        Navigator.pushReplacementNamed(context, '/main_navigation');
      } else {
        // NEW: Using your key from AppLocalizations
        setState(() => _errorMessage = localizations.invalid_login_credentials!);
      }
    }
  }

  // Handles new user registration logic.
  void _register() async {
    final localizations = AppLocalizations.of(context)!;
    if (_formKey.currentState!.validate()) {
      final username = _usernameController.text.trim();
      final password = _passwordController.text.trim();

      setState(() => _errorMessage = '');

      final success = await _authService.register(username, password);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            // NEW: Using your key from AppLocalizations
            content: Text(localizations.registration_successful!),
          ),
        );
        _clearForm();
        _toggleFormType();
      } else {
        // NEW: Using your key from AppLocalizations
        setState(() => _errorMessage = localizations.registration_failed!);
      }
    }
  }

  // Clears all text field controllers.
  void _clearForm() {
    _usernameController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
  }

  // Toggles between login and registration views.
  void _toggleFormType() {
    setState(() {
      _formType = _formType == _FormType.login ? _FormType.register : _FormType.login;
      _clearForm();
      _errorMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: CustomAppBar(
        title: _formType == _FormType.login ? localizations.loginTitle! : localizations.registerTitle!,
        actions: const [
          LanguageSwitcherButton(),
          ThemeSwitcherButton(),
        ],
      ),
      body: CustomBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: _formType == _FormType.login
                ? LoginView(
                    formKey: _formKey,
                    usernameController: _usernameController,
                    passwordController: _passwordController,
                    onLoginPressed: _login,
                    onSwitchToRegister: _toggleFormType,
                    errorMessage: _errorMessage,
                  )
                : RegisterView(
                    formKey: _formKey,
                    usernameController: _usernameController,
                    passwordController: _passwordController,
                    confirmPasswordController: _confirmPasswordController,
                    onRegisterPressed: _register,
                    onSwitchToLogin: _toggleFormType,
                    errorMessage: _errorMessage,
                  ),
          ),
        ),
      ),
    );
  }
}