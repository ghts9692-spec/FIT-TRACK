class User {
  final String uid;
  final String username;
  final String email;
  final DateTime createdAt;
  final int totalWorkouts;
  final double totalCaloriesBurned;
  final List<String> favoriteWorkoutIds;

  User({
    required this.uid,
    required this.username,
    required this.email,
    required this.createdAt,
    this.totalWorkouts = 0,
    this.totalCaloriesBurned = 0.0,
    this.favoriteWorkoutIds = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] as String,
      username: json['username'] as String,
      email: json['email'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      totalWorkouts: json['totalWorkouts'] as int? ?? 0,
      totalCaloriesBurned: (json['totalCaloriesBurned'] as num?)?.toDouble() ?? 0.0,
      favoriteWorkoutIds: List<String>.from(json['favoriteWorkoutIds'] as List? ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'username': username,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
      'totalWorkouts': totalWorkouts,
      'totalCaloriesBurned': totalCaloriesBurned,
      'favoriteWorkoutIds': favoriteWorkoutIds,
    };
  }

  User copyWith({
    String? uid,
    String? username,
    String? email,
    DateTime? createdAt,
    int? totalWorkouts,
    double? totalCaloriesBurned,
    List<String>? favoriteWorkoutIds,
  }) {
    return User(
      uid: uid ?? this.uid,
      username: username ?? this.username,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      totalWorkouts: totalWorkouts ?? this.totalWorkouts,
      totalCaloriesBurned: totalCaloriesBurned ?? this.totalCaloriesBurned,
      favoriteWorkoutIds: favoriteWorkoutIds ?? this.favoriteWorkoutIds,
    );
  }
}
