class Workout {
  final String id;
  final String userId;
  final String name;
  final String description;
  final List<WorkoutExercise> exercises;
  final DateTime createdAt;
  final DateTime? completedAt;
  final int durationMinutes;
  final double caloriesBurned;
  final bool isCompleted;

  Workout({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.exercises,
    required this.createdAt,
    this.completedAt,
    required this.durationMinutes,
    required this.caloriesBurned,
    this.isCompleted = false,
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      exercises: (json['exercises'] as List?)
              ?.map((e) => WorkoutExercise.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: DateTime.parse(json['createdAt'] as String),
      completedAt: json['completedAt'] != null ? DateTime.parse(json['completedAt'] as String) : null,
      durationMinutes: json['durationMinutes'] as int,
      caloriesBurned: (json['caloriesBurned'] as num?)?.toDouble() ?? 0.0,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'description': description,
      'exercises': exercises.map((e) => e.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
      'durationMinutes': durationMinutes,
      'caloriesBurned': caloriesBurned,
      'isCompleted': isCompleted,
    };
  }

  Workout copyWith({
    String? id,
    String? userId,
    String? name,
    String? description,
    List<WorkoutExercise>? exercises,
    DateTime? createdAt,
    DateTime? completedAt,
    int? durationMinutes,
    double? caloriesBurned,
    bool? isCompleted,
  }) {
    return Workout(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      description: description ?? this.description,
      exercises: exercises ?? this.exercises,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      caloriesBurned: caloriesBurned ?? this.caloriesBurned,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class WorkoutExercise {
  final String exerciseId;
  final String name;
  final int sets;
  final int reps;
  final int durationSeconds;
  final String targetMuscle;
  final String? imageUrl;

  WorkoutExercise({
    required this.exerciseId,
    required this.name,
    required this.sets,
    required this.reps,
    required this.durationSeconds,
    required this.targetMuscle,
    this.imageUrl,
  });

  factory WorkoutExercise.fromJson(Map<String, dynamic> json) {
    return WorkoutExercise(
      exerciseId: json['exerciseId'] as String,
      name: json['name'] as String,
      sets: json['sets'] as int,
      reps: json['reps'] as int,
      durationSeconds: json['durationSeconds'] as int,
      targetMuscle: json['targetMuscle'] as String,
      imageUrl: json['imageUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exerciseId': exerciseId,
      'name': name,
      'sets': sets,
      'reps': reps,
      'durationSeconds': durationSeconds,
      'targetMuscle': targetMuscle,
      'imageUrl': imageUrl,
    };
  }
}
