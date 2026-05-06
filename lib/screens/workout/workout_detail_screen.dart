import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../utils/utils.dart';
import '../../widgets/widgets.dart';

class WorkoutDetailScreen extends StatefulWidget {
  final String workoutId;

  const WorkoutDetailScreen({Key? key, required this.workoutId}) : super(key: key);

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutProvider>(
      builder: (context, workoutProvider, child) {
        final workout = workoutProvider.getWorkoutById(widget.workoutId);

        if (workout == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Workout Detail')),
            body: const Center(child: Text('Workout not found')),
          );
        }

        final isFavorite = workoutProvider.isFavorite(workout.id);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Workout Detail'),
            actions: [
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
                onPressed: () {
                  if (isFavorite) {
                    workoutProvider.removeFromFavorites(workout.id);
                  } else {
                    workoutProvider.addToFavorites(workout.id);
                  }
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Workout Title & Stats
                Text(
                  workout.name,
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 8),
                Text(
                  workout.description,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                // Quick Stats
                Row(
                  children: [
                    Expanded(
                      child: _StatBox(
                        label: 'Duration',
                        value: '${workout.durationMinutes} min',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatBox(
                        label: 'Calories',
                        value: AppHelpers.formatCalories(workout.caloriesBurned),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatBox(
                        label: 'Status',
                        value: workout.isCompleted ? 'Completed' : 'Pending',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                // Exercises Section
                Text(
                  'Exercises',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: workout.exercises.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final exercise = workout.exercises[index];
                    return ExerciseCard(exercise: exercise);
                  },
                ),
                const SizedBox(height: 32),
                // Action Buttons
                if (!workout.isCompleted)
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            final updatedWorkout = workout.copyWith(isCompleted: true);
                            workoutProvider.updateWorkout(updatedWorkout);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Workout marked as completed!')),
                            );
                            context.pop();
                          },
                          child: const Text('Mark as Completed'),
                        ),
                      ),
                    ],
                  )
                else
                  Center(
                    child: Chip(
                      label: const Text('Completed'),
                      backgroundColor: AppTheme.successColor,
                      labelStyle: const TextStyle(color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatBox extends StatelessWidget {
  final String label;
  final String value;

  const _StatBox({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light
            ? Colors.grey[100]
            : Colors.grey[800],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
