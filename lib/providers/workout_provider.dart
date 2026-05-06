import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/services.dart';

class WorkoutProvider extends ChangeNotifier {
  final StorageService _storageService;
  List<Workout> _workouts = [];
  List<String> _favorites = [];
  bool _isLoading = false;

  WorkoutProvider({required StorageService storageService})
      : _storageService = storageService;

  // Getters
  List<Workout> get workouts => _workouts;
  List<Workout> get recentWorkouts =>
      _workouts.where((w) => w.isCompleted).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  List<Workout> get favorites => _workouts.where((w) => _favorites.contains(w.id)).toList();
  bool get isLoading => _isLoading;
  
  int get totalWorkouts => _workouts.length;
  double get totalCaloriesBurned => _workouts.fold(0.0, (sum, w) => sum + w.caloriesBurned);

  // Load workouts from storage
  Future<void> loadWorkouts() async {
    _isLoading = true;
    notifyListeners();

    _workouts = _storageService.getWorkouts();
    _favorites = _storageService.getFavorites();

    _isLoading = false;
    notifyListeners();
  }

  // Add workout
  Future<void> addWorkout(Workout workout) async {
    await _storageService.addWorkout(workout);
    _workouts.add(workout);
    notifyListeners();
  }

  // Update workout
  void updateWorkout(Workout updatedWorkout) {
    final index = _workouts.indexWhere((w) => w.id == updatedWorkout.id);
    if (index != -1) {
      _workouts[index] = updatedWorkout;
      notifyListeners();
    }
  }

  // Delete workout
  Future<void> deleteWorkout(String workoutId) async {
    _workouts.removeWhere((w) => w.id == workoutId);
    await _storageService.saveWorkouts(_workouts);
    notifyListeners();
  }

  // Add to favorites
  Future<void> addToFavorites(String workoutId) async {
    await _storageService.addFavorite(workoutId);
    _favorites = _storageService.getFavorites();
    notifyListeners();
  }

  // Remove from favorites
  Future<void> removeFromFavorites(String workoutId) async {
    await _storageService.removeFavorite(workoutId);
    _favorites = _storageService.getFavorites();
    notifyListeners();
  }

  // Check if favorite
  bool isFavorite(String workoutId) {
    return _storageService.isFavorite(workoutId);
  }

  // Get workout by ID
  Workout? getWorkoutById(String id) {
    try {
      return _workouts.firstWhere((w) => w.id == id);
    } catch (e) {
      return null;
    }
  }
}
