import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class StorageService {
  static const String _workoutsKey = 'workouts';
  static const String _favoritesKey = 'favorites';
  static const String _userKey = 'user';
  static const String _settingsKey = 'settings';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Save user preferences
  Future<void> saveUser(User user) async {
    await _prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  // Get user preferences
  User? getUser() {
    final userJson = _prefs.getString(_userKey);
    if (userJson == null) return null;
    return User.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
  }

  // Save workouts
  Future<void> saveWorkouts(List<Workout> workouts) async {
    final workoutsJson = workouts.map((w) => jsonEncode(w.toJson())).toList();
    await _prefs.setStringList(_workoutsKey, workoutsJson);
  }

  // Get workouts
  List<Workout> getWorkouts() {
    final workoutsJson = _prefs.getStringList(_workoutsKey) ?? [];
    return workoutsJson
        .map((w) => Workout.fromJson(jsonDecode(w) as Map<String, dynamic>))
        .toList();
  }

  // Add workout
  Future<void> addWorkout(Workout workout) async {
    final workouts = getWorkouts();
    workouts.add(workout);
    await saveWorkouts(workouts);
  }

  // Save favorite workouts
  Future<void> saveFavorites(List<String> favoriteIds) async {
    await _prefs.setStringList(_favoritesKey, favoriteIds);
  }

  // Get favorite workouts
  List<String> getFavorites() {
    return _prefs.getStringList(_favoritesKey) ?? [];
  }

  // Add favorite
  Future<void> addFavorite(String workoutId) async {
    final favorites = getFavorites();
    if (!favorites.contains(workoutId)) {
      favorites.add(workoutId);
      await saveFavorites(favorites);
    }
  }

  // Remove favorite
  Future<void> removeFavorite(String workoutId) async {
    final favorites = getFavorites();
    favorites.removeWhere((id) => id == workoutId);
    await saveFavorites(favorites);
  }

  // Check if favorite
  bool isFavorite(String workoutId) {
    return getFavorites().contains(workoutId);
  }

  // Save settings
  Future<void> saveSettings(Map<String, dynamic> settings) async {
    await _prefs.setString(_settingsKey, jsonEncode(settings));
  }

  // Get settings
  Map<String, dynamic> getSettings() {
    final settingsJson = _prefs.getString(_settingsKey);
    if (settingsJson == null) {
      return {
        'isDarkMode': false,
        'notificationsEnabled': true,
        'unitPreference': 'kg', // kg or lbs
      };
    }
    return jsonDecode(settingsJson) as Map<String, dynamic>;
  }

  // Update setting
  Future<void> updateSetting(String key, dynamic value) async {
    final settings = getSettings();
    settings[key] = value;
    await saveSettings(settings);
  }

  // Clear all data
  Future<void> clearAllData() async {
    await _prefs.clear();
  }

  // Clear workouts
  Future<void> clearWorkouts() async {
    await _prefs.remove(_workoutsKey);
  }
}
