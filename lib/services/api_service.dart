import 'package:dio/dio.dart';
import '../models/exercise_model.dart';

class ExerciseApiService {
  final String _baseUrl = 'https://exercisedb.p.rapidapi.com/exercises';
  final String _rapidApiKey = 'YOUR_RAPIDAPI_KEY_HERE'; // Replace with your key
  final String _rapidApiHost = 'exercisedb.p.rapidapi.com';

  late Dio _dio;

  ExerciseApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        options.headers['x-rapidapi-key'] = _rapidApiKey;
        options.headers['x-rapidapi-host'] = _rapidApiHost;
        return handler.next(options);
      },
    ));
  }

  // Get all exercises
  Future<List<Exercise>> getAllExercises({int limit = 100}) async {
    try {
      final response = await _dio.get('', queryParameters: {'limit': limit});
      
      final List<Exercise> exercises = (response.data as List)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList();
      
      return exercises;
    } catch (e) {
      throw Exception('Failed to fetch exercises: $e');
    }
  }

  // Search exercises by name
  Future<List<Exercise>> searchExercisesByName(String name) async {
    try {
      final response = await _dio.get('/name/$name');
      
      final List<Exercise> exercises = (response.data as List)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList();
      
      return exercises;
    } catch (e) {
      throw Exception('Failed to search exercises: $e');
    }
  }

  // Get exercises by target muscle
  Future<List<Exercise>> getExercisesByTargetMuscle(String target) async {
    try {
      final response = await _dio.get('/target/$target');
      
      final List<Exercise> exercises = (response.data as List)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList();
      
      return exercises;
    } catch (e) {
      throw Exception('Failed to fetch exercises by target: $e');
    }
  }

  // Get exercises by body part
  Future<List<Exercise>> getExercisesByBodyPart(String bodyPart) async {
    try {
      final response = await _dio.get('/bodypart/$bodyPart');
      
      final List<Exercise> exercises = (response.data as List)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList();
      
      return exercises;
    } catch (e) {
      throw Exception('Failed to fetch exercises by body part: $e');
    }
  }

  // Get exercises by equipment
  Future<List<Exercise>> getExercisesByEquipment(String equipment) async {
    try {
      final response = await _dio.get('/equipment/$equipment');
      
      final List<Exercise> exercises = (response.data as List)
          .map((e) => Exercise.fromJson(e as Map<String, dynamic>))
          .toList();
      
      return exercises;
    } catch (e) {
      throw Exception('Failed to fetch exercises by equipment: $e');
    }
  }
}
