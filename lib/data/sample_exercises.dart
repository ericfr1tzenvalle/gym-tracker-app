import '../models/exercises.dart';
import '../models/muscle_groups.dart';

const sampleExercises = <Exercise>[
  Exercise(
    id: '1',
    name: 'Pulldown',
    muscleGroup: MuscleGroup.back,
    description:
        'Pull the bar down to your chest while keeping your back straight.',
  ),
  Exercise(
    id: '2',
    name: 'Pulley',
    muscleGroup: MuscleGroup.back,
    description:
        'Pull the pulley towards your chest while keeping your elbows close to your body.',
  ),
  Exercise(
    id: '3',
    name: 'Barbell Row',
    muscleGroup: MuscleGroup.back,
    description:
        'Bend over and pull the barbell towards your stomach while keeping your back straight.',
  ),
  Exercise(
    id: '4',
    name: 'Biceps Curl',
    muscleGroup: MuscleGroup.arms,
    description:
        'Curl the dumbbells towards your shoulders while keeping your elbows close to your body.',
  ),
  Exercise(
    id: '5',
    name: 'Hammer Curl',
    muscleGroup: MuscleGroup.arms,
    description:
        'Curl the dumbbells towards your shoulders with your palms facing each other.',
  ),
  Exercise(
    id: '6',
    name: 'Triceps Pushdown',
    muscleGroup: MuscleGroup.arms,
    description:
        'Push the bar down towards your thighs while keeping your elbows close to your body.',
  ),
  Exercise(id: '7', name: 'Bench Press', muscleGroup: MuscleGroup.chest),
  Exercise(
    id: '8',
    name: 'Incline Dumbbell Press',
    muscleGroup: MuscleGroup.chest,
  ),
  Exercise(id: '9', name: 'Squat', muscleGroup: MuscleGroup.legs),
  Exercise(id: '10', name: 'Leg Press', muscleGroup: MuscleGroup.legs),
  Exercise(id: '11', name: 'Lunges', muscleGroup: MuscleGroup.legs),
  Exercise(
    id: '12',
    name: 'Barbell Incline Press',
    muscleGroup: MuscleGroup.chest,
  ),
  Exercise(
    id: '13',
    name: 'Dumbbell Bench Press',
    muscleGroup: MuscleGroup.chest,
  ),
  Exercise(
    id: '14',
    name: 'Machine Chest Press',
    muscleGroup: MuscleGroup.chest,
  ),
  Exercise(id: '15', name: 'Push-Up', muscleGroup: MuscleGroup.chest),
  Exercise(id: '16', name: 'Dumbbell Fly', muscleGroup: MuscleGroup.chest),
  Exercise(id: '17', name: 'Pec Deck', muscleGroup: MuscleGroup.chest),
  Exercise(id: '18', name: 'Cable Crossover', muscleGroup: MuscleGroup.chest),
  Exercise(id: '19', name: 'Pull-Up', muscleGroup: MuscleGroup.back),
  Exercise(id: '20', name: 'Chin-Up', muscleGroup: MuscleGroup.back),
  Exercise(id: '21', name: 'Seated Cable Row', muscleGroup: MuscleGroup.back),
  Exercise(
    id: '22',
    name: 'Single-Arm Dumbbell Row',
    muscleGroup: MuscleGroup.back,
  ),
  Exercise(
    id: '23',
    name: 'Chest-Supported Row',
    muscleGroup: MuscleGroup.back,
  ),
  Exercise(id: '24', name: 'T-Bar Row', muscleGroup: MuscleGroup.back),
  Exercise(
    id: '25',
    name: 'Straight-Arm Cable Pulldown',
    muscleGroup: MuscleGroup.back,
  ),
  Exercise(id: '26', name: 'Barbell Curl', muscleGroup: MuscleGroup.arms),
  Exercise(id: '27', name: 'Preacher Curl', muscleGroup: MuscleGroup.arms),
  Exercise(
    id: '28',
    name: 'Incline Dumbbell Curl',
    muscleGroup: MuscleGroup.arms,
  ),
  Exercise(id: '29', name: 'Cable Curl', muscleGroup: MuscleGroup.arms),
  Exercise(
    id: '30',
    name: 'Overhead Cable Triceps Extension',
    muscleGroup: MuscleGroup.arms,
  ),
  Exercise(
    id: '31',
    name: 'Dumbbell Skull Crusher',
    muscleGroup: MuscleGroup.arms,
  ),
  Exercise(
    id: '32',
    name: 'Close-Grip Bench Press',
    muscleGroup: MuscleGroup.arms,
  ),
  Exercise(id: '33', name: 'Parallel Bar Dip', muscleGroup: MuscleGroup.arms),
  Exercise(id: '34', name: 'Front Squat', muscleGroup: MuscleGroup.legs),
  Exercise(id: '35', name: 'Goblet Squat', muscleGroup: MuscleGroup.legs),
  Exercise(id: '36', name: 'Hack Squat', muscleGroup: MuscleGroup.legs),
  Exercise(
    id: '37',
    name: 'Bulgarian Split Squat',
    muscleGroup: MuscleGroup.legs,
  ),
  Exercise(id: '38', name: 'Step-Up', muscleGroup: MuscleGroup.legs),
  Exercise(id: '39', name: 'Leg Extension', muscleGroup: MuscleGroup.legs),
  Exercise(id: '40', name: 'Seated Leg Curl', muscleGroup: MuscleGroup.legs),
  Exercise(id: '41', name: 'Lying Leg Curl', muscleGroup: MuscleGroup.legs),
  Exercise(id: '42', name: 'Romanian Deadlift', muscleGroup: MuscleGroup.legs),
  Exercise(id: '43', name: 'Barbell Hip Thrust', muscleGroup: MuscleGroup.legs),
  Exercise(
    id: '44',
    name: 'Cable Hip Abduction',
    muscleGroup: MuscleGroup.legs,
  ),
  Exercise(
    id: '45',
    name: 'Hip Adduction Machine',
    muscleGroup: MuscleGroup.legs,
  ),
  Exercise(
    id: '46',
    name: 'Standing Calf Raise',
    muscleGroup: MuscleGroup.legs,
  ),
  Exercise(id: '47', name: 'Seated Calf Raise', muscleGroup: MuscleGroup.legs),
  Exercise(
    id: '48',
    name: 'Barbell Overhead Press',
    muscleGroup: MuscleGroup.shoulders,
  ),
  Exercise(
    id: '49',
    name: 'Seated Dumbbell Shoulder Press',
    muscleGroup: MuscleGroup.shoulders,
  ),
  Exercise(
    id: '50',
    name: 'Machine Shoulder Press',
    muscleGroup: MuscleGroup.shoulders,
  ),
  Exercise(
    id: '51',
    name: 'Dumbbell Lateral Raise',
    muscleGroup: MuscleGroup.shoulders,
  ),
  Exercise(
    id: '52',
    name: 'Cable Lateral Raise',
    muscleGroup: MuscleGroup.shoulders,
  ),
  Exercise(
    id: '53',
    name: 'Reverse Pec Deck',
    muscleGroup: MuscleGroup.shoulders,
  ),
  Exercise(
    id: '54',
    name: 'Cable Face Pull',
    muscleGroup: MuscleGroup.shoulders,
  ),
  Exercise(id: '55', name: 'Cable Crunch', muscleGroup: MuscleGroup.core),
  Exercise(id: '56', name: 'Hanging Knee Raise', muscleGroup: MuscleGroup.core),
  Exercise(id: '57', name: 'Reverse Crunch', muscleGroup: MuscleGroup.core),
  Exercise(id: '58', name: 'Ab Wheel Rollout', muscleGroup: MuscleGroup.core),
  Exercise(id: '59', name: 'Pallof Press', muscleGroup: MuscleGroup.core),
];
