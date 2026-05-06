import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/services.dart';

class ExerciseProvider extends ChangeNotifier {
  final ExerciseApiService _apiService;
  List<Exercise> _exercises = [];
  List<Exercise> _filteredExercises = [];
  bool _isLoading = false;
  String? _errorMessage;

  ExerciseProvider({required ExerciseApiService apiService}) : _apiService = apiService;

  // Getters
  List<Exercise> get exercises => _exercises;
  List<Exercise> get filteredExercises => _filteredExercises.isEmpty ? _exercises : _filteredExercises;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Get all exercises
  Future<void> getAllExercises() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _exercises = await _apiService.getAllExercises(limit: 100);
      _filteredExercises = [];

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search exercises by name
  Future<void> searchExercisesByName(String name) async {
    if (name.isEmpty) {
      _filteredExercises = [];
      notifyListeners();
      return;
    }

    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _filteredExercises = await _apiService.searchExercisesByName(name);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get exercises by target muscle
  Future<void> getExercisesByTargetMuscle(String target) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _filteredExercises = await _apiService.getExercisesByTargetMuscle(target);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get exercises by body part
  Future<void> getExercisesByBodyPart(String bodyPart) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _filteredExercises = await _apiService.getExercisesByBodyPart(bodyPart);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Get exercises by equipment
  Future<void> getExercisesByEquipment(String equipment) async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      _filteredExercises = await _apiService.getExercisesByEquipment(equipment);

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear filters
  void clearFilters() {
    _filteredExercises = [];
    _errorMessage = null;
    notifyListeners();
  }
}
