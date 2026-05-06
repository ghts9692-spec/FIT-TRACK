class Exercise {
  final String id;
  final String name;
  final String targetMuscle;
  final String equipment;
  final String bodyPart;
  final String instructions;
  final String? imageUrl;

  Exercise({
    required this.id,
    required this.name,
    required this.targetMuscle,
    required this.equipment,
    required this.bodyPart,
    required this.instructions,
    this.imageUrl,
  });

  factory Exercise.fromJson(Map<String, dynamic> json) {
    return Exercise(
      id: json['id'] as String? ?? json['name'],
      name: json['name'] as String,
      targetMuscle: json['target'] as String? ?? '',
      equipment: json['equipment'] as String? ?? 'None',
      bodyPart: json['bodyPart'] as String? ?? '',
      instructions: json['instructions'] as String? ?? '',
      imageUrl: json['gifUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'target': targetMuscle,
      'equipment': equipment,
      'bodyPart': bodyPart,
      'instructions': instructions,
      'gifUrl': imageUrl,
    };
  }
}
