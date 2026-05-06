import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/providers.dart';
import '../../utils/utils.dart';
import '../../widgets/widgets.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _selectedFilter = '';
  String _searchQuery = '';
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExerciseProvider>().getAllExercises();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Exercises'),
        elevation: 0,
      ),
      body: Consumer<ExerciseProvider>(
        builder: (context, exerciseProvider, child) {
          return Column(
            children: [
              // Search Bar
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search exercises...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                              exerciseProvider.clearFilters();
                            },
                          )
                        : null,
                  ),
                  onChanged: (value) {
                    setState(() => _searchQuery = value);
                    if (value.isNotEmpty) {
                      exerciseProvider.searchExercisesByName(value);
                    } else {
                      exerciseProvider.clearFilters();
                    }
                  },
                ),
              ),
              // Filters
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    ...AppConstants.targetMuscles.map(
                      (muscle) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(muscle),
                          selected: _selectedFilter == muscle,
                          onSelected: (selected) {
                            setState(() => _selectedFilter = selected ? muscle : '');
                            if (selected) {
                              exerciseProvider.getExercisesByTargetMuscle(muscle);
                            } else {
                              exerciseProvider.clearFilters();
                            }
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Exercises List
              Expanded(
                child: exerciseProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : exerciseProvider.filteredExercises.isEmpty && exerciseProvider.exercises.isNotEmpty
                        ? Center(
                            child: Text(
                              'No exercises found',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: exerciseProvider.filteredExercises.isNotEmpty
                                ? exerciseProvider.filteredExercises.length
                                : exerciseProvider.exercises.length,
                            itemBuilder: (context, index) {
                              final exercise = exerciseProvider.filteredExercises.isNotEmpty
                                  ? exerciseProvider.filteredExercises[index]
                                  : exerciseProvider.exercises[index];

                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: ExerciseListItem(exercise: exercise),
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }
}
