import 'package:flutter/material.dart';
import 'package:gym_tracker_app/controllers/exercise_controller.dart';
import 'package:gym_tracker_app/controllers/workout_controller.dart';
import 'package:gym_tracker_app/models/muscle_groups.dart';
import 'package:gym_tracker_app/widgets/app_logo.dart';
import 'package:gym_tracker_app/widgets/glass_surface.dart';

class ExerciseSelectionPage extends StatefulWidget {
  const ExerciseSelectionPage({
    super.key,
    required this.workoutId,
    required this.controller,
    required this.exerciseController,
  });

  final String workoutId;
  final WorkoutController controller;
  final ExerciseController exerciseController;

  @override
  State<ExerciseSelectionPage> createState() => _ExerciseSelectionPageState();
}

class _ExerciseSelectionPageState extends State<ExerciseSelectionPage> {
  MuscleGroup? _selectedMuscleGroup;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final allExercises = widget.exerciseController.getAllExercises();
    final filteredExercises = allExercises.where((exercise) {
      final matchesGroup =
          _selectedMuscleGroup == null ||
          exercise.muscleGroup == _selectedMuscleGroup;
      return matchesGroup && exercise.name.toLowerCase().contains(_query);
    }).toList();

    return Scaffold(
      appBar: GlassAppBar(title: const AppLogo()),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: SearchBar(
                hintText: 'Search exercises',
                onChanged: (value) =>
                    setState(() => _query = value.trim().toLowerCase()),
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 30,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 22),
                itemBuilder: ((context, index) {
                  if (index == 0) {
                    return ChoiceChip(
                      label: const Text('ALL'),
                      selected: _selectedMuscleGroup == null,
                      onSelected: (_) {
                        setState(() {
                          _selectedMuscleGroup = null;
                        });
                      },
                      labelStyle: TextStyle(
                        fontFamily: 'Montserrat',
                        color: Color(0xFFCA2123),
                      ),
                      side: BorderSide(color: Colors.black),
                      showCheckmark: false,
                      selectedColor: Colors.black,
                    );
                  }
                  final muscleGroup = MuscleGroup.values[index - 1];
                  return ChoiceChip(
                    label: Text(muscleGroup.name.toUpperCase()),
                    selected: _selectedMuscleGroup == muscleGroup,
                    onSelected: (bool isSelected) {
                      setState(() {
                        _selectedMuscleGroup = isSelected ? muscleGroup : null;
                      });
                    },
                    labelStyle: TextStyle(
                      fontFamily: 'Montserrat',
                      color: Color(0xFFCA2123),
                    ),
                    side: BorderSide(color: Colors.black),
                    showCheckmark: false,
                    selectedColor: Colors.black,
                  );
                }),
                separatorBuilder: ((context, index) {
                  return SizedBox(width: 8);
                }),
                itemCount: MuscleGroup.values.length + 1,
                scrollDirection: Axis.horizontal,
              ),
            ),
            SizedBox(height: 22),
            Divider(
              height: 4,
              thickness: 0.2,
              indent: 16,
              endIndent: 16,
              color: Colors.grey,
            ),
            if (filteredExercises.isEmpty)
              const Expanded(child: Center(child: Text('No exercises found.')))
            else
              Expanded(
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    final exercise = filteredExercises[index];
                    return ListTile(
                      title: Text(exercise.name),
                      onTap: () async {
                        final sets = TextEditingController(text: '3');
                        final minReps = TextEditingController(text: '8');
                        final reps = TextEditingController(text: '12');
                        final result = await showDialog<(int, int, int)>(
                          context: context,
                          builder: (dialogContext) => AlertDialog(
                            title: Text(exercise.name),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text('Suggested: 3 sets of 8–12 reps'),
                                TextField(
                                  controller: sets,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Sets',
                                  ),
                                ),
                                TextField(
                                  controller: minReps,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Minimum reps',
                                  ),
                                ),
                                TextField(
                                  controller: reps,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Maximum reps',
                                  ),
                                ),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(dialogContext),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                onPressed: () {
                                  final count = int.tryParse(sets.text);
                                  final minimum = int.tryParse(minReps.text);
                                  final repetitions = int.tryParse(reps.text);
                                  if (count == null ||
                                      count < 1 ||
                                      minimum == null ||
                                      minimum < 1 ||
                                      repetitions == null ||
                                      repetitions < minimum) {
                                    return;
                                  }
                                  Navigator.pop(dialogContext, (
                                    count,
                                    minimum,
                                    repetitions,
                                  ));
                                },
                                child: const Text('Add'),
                              ),
                            ],
                          ),
                        );
                        sets.dispose();
                        minReps.dispose();
                        reps.dispose();
                        if (result == null || !context.mounted) return;
                        final added = widget.controller.addExerciseToWorkout(
                          widget.workoutId,
                          exercise,
                          plannedSets: result.$1,
                          plannedMinRepetitions: result.$2,
                          plannedRepetitions: result.$3,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              added
                                  ? 'Exercise added to workout.'
                                  : 'This exercise is already in the workout.',
                            ),
                          ),
                        );
                        if (added) Navigator.pop(context);
                      },
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 8);
                  },
                  itemCount: filteredExercises.length,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
