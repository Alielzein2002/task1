import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/movie.dart';

// Manages a list of favourite items for multiple users.
class FavouritesController extends ChangeNotifier {
  static const String _allUserFavouritesKey = 'all_user_favourites';
  // Stores all user favourites, with user ID as the key.
  Map<String, List<Map<String, dynamic>>> _allUserFavourites = {};
  String? _currentUserId; // ID of the currently logged-in user.

  String? get currentUserId => _currentUserId;
  bool get isLoggedIn => _currentUserId != null;

  FavouritesController() {
    _loadAllUserFavourites(); // Load favourites from storage when created.
  }
  // Returns all favourites for the current user.
  List<Map<String, dynamic>> get favourites {
    if (_currentUserId == null) return [];
    _allUserFavourites.putIfAbsent(_currentUserId!, () => []);
    return _allUserFavourites[_currentUserId]!;
  }
  // Returns only the favourite Movies for the current user.
  List<Movie> get favouriteMovies {
    if (_currentUserId == null) return [];
    final allUserFavs = _allUserFavourites[_currentUserId] ?? [];
    return allUserFavs
        .where((item) => item['category'] == 'movie') // Filter by movie category.
        .map((map) => Movie.fromMap(map)) // Convert map to Movie object.
        .toList();
  }
  // Sets the current user and saves previous user's data.
  void setCurrentUser(String userId) {
    if (_currentUserId != null) _saveAllUserFavourites();
    _currentUserId = userId;
    _allUserFavourites.putIfAbsent(_currentUserId!, () => []);
    notifyListeners(); // Notify widgets of the user change.
  }
  // Clears the current user and saves their data.
  void clearCurrentUser() {
    if (_currentUserId != null) _saveAllUserFavourites();
    _currentUserId = null;
    notifyListeners(); // Notify widgets of the user change.
  }
  // Adds an item to the current user's favourites.
  void addToFavourites(Map<String, dynamic> item) {
    if (_currentUserId == null) return;
    final userFavs = _allUserFavourites[_currentUserId!];
    final itemId = item['id'];
    final itemCategory = item['category'];

    if (itemId != null && itemCategory != null && userFavs != null) {
      if (!userFavs.any((fav) => fav['id'] == itemId && fav['category'] == itemCategory)) {
        userFavs.add(item);
        _saveAllUserFavourites(); // Save changes to storage.
        notifyListeners(); // Update listening widgets.
      }
    }
  }
  // Removes an item from the current user's favourites.
  void removeFromFavourites(Map<String, dynamic> item) {
    if (_currentUserId == null) return;
    final userFavs = _allUserFavourites[_currentUserId!];

    if (userFavs == null) return;

    final itemId = item['id'];
    final itemCategory = item['category'];

    if (itemId != null && itemCategory != null) {
      userFavs.removeWhere((fav) => fav['id'] == itemId && fav['category'] == itemCategory);
      _saveAllUserFavourites(); // Save changes.
      notifyListeners(); // Update listening widgets.
    }
  }
  // Checks if an item is a favourite for the current user.
  bool isFavourite(Map<String, dynamic> item) {
    if (_currentUserId == null) return false;
    final userFavs = _allUserFavourites[_currentUserId!];

    if (userFavs == null) return false;

    final itemId = item['id'];
    final itemCategory = item['category'];

    if (itemId == null || itemCategory == null) return false;

    return userFavs.any((fav) => fav['id'] == itemId && fav['category'] == itemCategory);
  }
  // Loads all user favourites from local storage.
  Future<void> _loadAllUserFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? favouritesJson = prefs.getString(_allUserFavouritesKey);
    if (favouritesJson != null) {
      final Map<String, dynamic> decoded = jsonDecode(favouritesJson);

      _allUserFavourites = decoded.map(
        (key, value) => MapEntry(
          key,
          (value as List<dynamic>).map((item) => item as Map<String, dynamic>).toList(),
        ),
      );
      notifyListeners(); // Update widgets after loading.
    }
  }
  // Saves all user favourites to local storage.
  Future<void> _saveAllUserFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(_allUserFavourites);
    await prefs.setString(_allUserFavouritesKey, encoded);
  }
  // Saves data before the controller is disposed.
  @override
  void dispose() {
    _saveAllUserFavourites();
    super.dispose();
  }
}