import 'package:shared_preferences/shared_preferences.dart'; // For local data storage.
import 'dart:convert'; // For JSON encoding and decoding.

/// A service class for handling user authentication (registration and login).
///
/// This class uses `shared_preferences` to store user data locally.
///
/// WARNING: Storing plain passwords as done here is INSECURE for a real application.
/// In a production app, always hash passwords and use a secure backend for authentication.
class AuthService {
  static const String _usersKey = 'app_users'; // Key for storing all user data in SharedPreferences.

  /// Private helper method to get an instance of `SharedPreferences`.
  ///
  /// Returns a `Future` that resolves to a `SharedPreferences` instance.
  Future<SharedPreferences> _getPrefs() async {
    return await SharedPreferences.getInstance();
  }

  /// Registers a new user with the given [username] and [password].
  ///
  /// Returns `true` if registration is successful (username is unique),
  /// `false` if the username already exists.
  Future<bool> register(String username, String password) async {
    final prefs = await _getPrefs();
    final usersJson = prefs.getString(_usersKey);
    Map<String, dynamic> users = {};

    // Decode existing users if available, otherwise initialize an empty map.
    if (usersJson != null) {
      users = jsonDecode(usersJson) as Map<String, dynamic>;
    }

    // Check if the username already exists in the stored data.
    if (users.containsKey(username)) {
      return false; // User with this username already exists.
    }

    // Store the new username and password.
    // In a real application, passwords should be securely hashed before storage.
    users[username] = password;
    await prefs.setString(_usersKey, jsonEncode(users)); // Save the updated users map.
    return true; // Registration successful.
  }

  /// Attempts to log in a user with the given [username] and [password].
  ///
  /// Returns the [username] (acting as a user ID for simplicity) if login is successful,
  /// otherwise returns `null` if the username does not exist or the password does not match.
  Future<String?> login(String username, String password) async {
    final prefs = await _getPrefs();
    final usersJson = prefs.getString(_usersKey);

    // If no users are registered yet, login cannot proceed.
    if (usersJson == null) {
      return null;
    }

    final users = jsonDecode(usersJson) as Map<String, dynamic>;

    // Check if the username exists and if the provided password matches the stored password.
    if (users.containsKey(username) && users[username] == password) {
      // For this example, the username is returned as the user ID.
      // In a real application, a unique, secure user ID from a backend would be used.
      return username; // Login successful, return the username.
    }
    return null; // Login failed (invalid username or password).
  }
}