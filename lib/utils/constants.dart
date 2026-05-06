class AppConstants {
  // App Info
  static const String appName = 'FitTrack Pro';
  static const String appVersion = '1.0.0';

  // Routes
  static const String homeRoute = '/';
  static const String loginRoute = '/login';
  static const String signupRoute = '/signup';
  static const String workoutDetailRoute = '/workout-detail';
  static const String favoritesRoute = '/favorites';
  static const String profileRoute = '/profile';
  static const String settingsRoute = '/settings';
  static const String exploreRoute = '/explore';

  // Target Muscles for exercises
  static const List<String> targetMuscles = [
    'chest',
    'back',
    'shoulders',
    'biceps',
    'triceps',
    'forearms',
    'abs',
    'obliques',
    'quads',
    'hamstrings',
    'glutes',
    'calves',
    'lats',
    'traps',
  ];

  // Body Parts
  static const List<String> bodyParts = [
    'chest',
    'back',
    'lower arms',
    'upper arms',
    'lower legs',
    'upper legs',
    'waist',
    'neck',
  ];

  // Equipment
  static const List<String> equipment = [
    'barbell',
    'dumbbell',
    'cable',
    'machine',
    'body weight',
    'kettlebell',
    'band',
    'medicine ball',
    'stability ball',
    'foam roll',
  ];

  // Pagination
  static const int pageSize = 20;

  // API Keys (Configure with your API keys)
  static const String rapidApiKey = 'YOUR_RAPIDAPI_KEY_HERE';
  static const String rapidApiHost = 'exercisedb.p.rapidapi.com';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String workoutsCollection = 'workouts';

  // Notification IDs
  static const int workoutReminderNotificationId = 1;
  static const int achievementNotificationId = 2;
}
