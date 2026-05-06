import 'package:flutter/material.dart';
import '../services/services.dart';

class SettingsProvider extends ChangeNotifier {
  final StorageService _storageService;
  bool _isDarkMode = false;
  bool _notificationsEnabled = true;
  String _unitPreference = 'kg'; // kg or lbs

  SettingsProvider({required StorageService storageService}) : _storageService = storageService;

  // Getters
  bool get isDarkMode => _isDarkMode;
  bool get notificationsEnabled => _notificationsEnabled;
  String get unitPreference => _unitPreference;

  // Load settings from storage
  Future<void> loadSettings() async {
    final settings = _storageService.getSettings();
    _isDarkMode = settings['isDarkMode'] ?? false;
    _notificationsEnabled = settings['notificationsEnabled'] ?? true;
    _unitPreference = settings['unitPreference'] ?? 'kg';
    notifyListeners();
  }

  // Toggle dark mode
  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    await _storageService.updateSetting('isDarkMode', _isDarkMode);
    notifyListeners();
  }

  // Toggle notifications
  Future<void> toggleNotifications() async {
    _notificationsEnabled = !_notificationsEnabled;
    await _storageService.updateSetting('notificationsEnabled', _notificationsEnabled);
    notifyListeners();
  }

  // Set unit preference
  Future<void> setUnitPreference(String unit) async {
    _unitPreference = unit;
    await _storageService.updateSetting('unitPreference', unit);
    notifyListeners();
  }

  // Clear all data
  Future<void> clearAllData() async {
    await _storageService.clearAllData();
    _isDarkMode = false;
    _notificationsEnabled = true;
    _unitPreference = 'kg';
    notifyListeners();
  }
}
