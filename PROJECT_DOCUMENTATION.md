# FitTrack Pro - Personal Fitness & Workout Tracker

A comprehensive Flutter mobile application for tracking fitness journeys, logging workouts, viewing exercise details, and discovering new workout routines through the ExerciseDB API.

## Project Overview

FitTrack Pro is a feature-rich fitness tracking application built with Flutter that combines local data persistence with real-time exercise discovery. Users can create accounts, log workouts, track their progress, and explore new exercises to add to their routines.

## Features Implemented

### ✅ 1. User Authentication
- **Sign Up**: Create accounts with username, email, and password
- **Login**: Secure login with email and password
- **Error Handling**: Comprehensive error messages for invalid credentials
- **Session Management**: Firebase Authentication integration
- **Implementation**: `lib/services/auth_service.dart`, `lib/screens/auth/`

### ✅ 2. Home Screen
- **App Logo & Header**: Professional app branding
- **Recent Workout Sessions**: Display completed workouts with timestamps
- **Quick Stats**: 
  - Total workouts completed
  - Total calories burned
- **Navigation**: Easy access to other screens via floating action button and menu
- **Implementation**: `lib/screens/home/home_screen.dart`

### ✅ 3. Workout Detail Screen
- **Workout Information**: Display name, description, and metadata
- **Exercise Breakdown**: 
  - Exercise name, sets, reps, duration
  - Target muscle groups
  - Exercise images/icons from API
- **Exercise Instructions**: Retrieved from ExerciseDB API
- **Navigation**: Seamless navigation from home screen
- **Favorite Toggle**: Add/remove from favorites
- **Implementation**: `lib/screens/workout/workout_detail_screen.dart`

### ✅ 4. API Integration (ExerciseDB)
- **Exercise Database**: Fetch exercises from RapidAPI ExerciseDB
- **Search Functionality**: Find exercises by name
- **Filtering**: Filter by:
  - Target muscle
  - Body part
  - Equipment used
- **Exercise Details**: Images, instructions, target muscles
- **Error Handling**: Graceful handling of API failures
- **Implementation**: `lib/services/api_service.dart`, `lib/providers/exercise_provider.dart`

### ✅ 5. Local Storage & Persistence
- **Shared Preferences**: Using `shared_preferences` package
- **Stored Data**:
  - User profile information
  - Workout history
  - Favorite workouts
  - User preferences
- **Offline Access**: All data available without internet
- **Implementation**: `lib/services/storage_service.dart`

### ✅ 6. Favorites/Profile Page
- **Saved Workouts**: View all favorited workouts
- **User Profile**: Display username, email, member since date
- **Statistics**: 
  - Total workouts
  - Total calories burned
  - Personal records
- **Account Information**: User details and membership info
- **Implementation**: `lib/screens/profile/`

### ✅ 7. Settings Menu
- **Hamburger Menu**: Accessible from home screen header
- **Menu Items**:
  - Profile
  - Settings
  - About
  - Logout
- **Easy Navigation**: Modal bottom sheet for intuitive access
- **Implementation**: `lib/screens/home/home_screen.dart`

### ✅ 8. Settings Screen
- **Appearance**:
  - Dark/Light theme toggle
  - Persisted theme preference
- **Notifications**:
  - Toggle notifications on/off
  - Configurable notification preferences
- **Units & Preferences**:
  - Weight unit preference (kg/lbs)
  - Other metric preferences
- **Data Management**:
  - Clear all data option
  - Confirmation dialogs
- **About Section**: App version and information
- **Implementation**: `lib/screens/settings/settings_screen.dart`

### ✅ 9. Push Notifications
- **Notification Service**: `flutter_local_notifications` integration
- **Features**:
  - Workout reminders
  - Achievement notifications
  - Configurable notification settings
  - Daily notification scheduling
- **Platform Support**: Android and iOS
- **Implementation**: `lib/services/notification_service.dart`

## Project Structure

```
lib/
├── models/                 # Data models
│   ├── user_model.dart
│   ├── workout_model.dart
│   ├── exercise_model.dart
│   └── models.dart        # Barrel export
│
├── services/              # Business logic & API calls
│   ├── auth_service.dart
│   ├── api_service.dart
│   ├── storage_service.dart
│   ├── notification_service.dart
│   └── services.dart      # Barrel export
│
├── providers/             # State management
│   ├── auth_provider.dart
│   ├── workout_provider.dart
│   ├── exercise_provider.dart
│   ├── settings_provider.dart
│   └── providers.dart     # Barrel export
│
├── screens/               # UI Screens
│   ├── auth/
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── workout/
│   │   └── workout_detail_screen.dart
│   ├── explore/
│   │   └── explore_screen.dart
│   ├── profile/
│   │   ├── favorites_screen.dart
│   │   └── profile_screen.dart
│   ├── settings/
│   │   └── settings_screen.dart
│   └── screens.dart       # Barrel export
│
├── widgets/               # Reusable UI components
│   ├── stats_card.dart
│   ├── workout_card.dart
│   ├── exercise_card.dart
│   ├── exercise_list_item.dart
│   └── widgets.dart       # Barrel export
│
├── utils/                 # Utilities
│   ├── theme.dart
│   ├── constants.dart
│   ├── helpers.dart
│   └── utils.dart         # Barrel export
│
├── router/
│   └── app_router.dart    # go_router configuration
│
├── main.dart              # App entry point
└── firebase_options.dart  # Firebase configuration
```

## Dependencies

### Core Dependencies
- **flutter**: Flutter SDK
- **provider**: ^6.1.0 - State management
- **go_router**: ^13.0.0 - Navigation and routing
- **firebase_core**: ^2.24.0 - Firebase core
- **firebase_auth**: ^4.16.0 - Authentication
- **cloud_firestore**: ^4.14.0 - Database
- **firebase_messaging**: ^14.7.0 - Push notifications

### Storage & Data
- **shared_preferences**: ^2.2.2 - Local data persistence
- **http**: ^1.1.0 - HTTP requests
- **dio**: ^5.3.1 - HTTP client with interceptors

### Notifications
- **flutter_local_notifications**: ^16.0.0 - Local notifications

### UI & Utilities
- **cached_network_image**: ^3.3.0 - Image caching
- **intl**: ^0.19.0 - Date formatting
- **connectivity_plus**: ^5.0.0 - Network connectivity
- **cupertino_icons**: ^1.0.8 - iOS style icons

## Setup Instructions

### Prerequisites
- Flutter SDK (version 3.10.4 or higher)
- Dart SDK
- Firebase project created
- RapidAPI account with ExerciseDB API key

### Installation Steps

1. **Clone/Setup Project**
   ```bash
   cd fit_track
   ```

2. **Get Dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   - Run: `flutterfire configure`
   - This generates proper `firebase_options.dart` file
   - Select your Firebase project
   - Follow CLI prompts

4. **Add ExerciseDB API Key**
   - Update `lib/services/api_service.dart`
   - Replace `YOUR_RAPIDAPI_KEY_HERE` with your actual API key
   - Get key from: https://rapidapi.com/api-sports/api/api-sports

5. **Enable Notifications (Optional)**
   - Set up Firebase Cloud Messaging
   - Download service account JSON
   - Add to Firebase console

6. **Run App**
   ```bash
   flutter run
   ```

## API Configuration

### ExerciseDB API Integration
- **Provider**: RapidAPI
- **Base URL**: `https://exercisedb.p.rapidapi.com/exercises`
- **Endpoints**:
  - `GET /exercises` - Get all exercises
  - `GET /exercises/name/{name}` - Search by name
  - `GET /exercises/target/{target}` - Filter by muscle
  - `GET /exercises/bodypart/{bodyPart}` - Filter by body part
  - `GET /exercises/equipment/{equipment}` - Filter by equipment

### Firebase Configuration
Required Collections:
- `users` - User profiles and preferences
- `workouts` - User workout history (optional - can use local storage)

## Authentication Flow

1. **New Users**:
   - Access Sign Up screen
   - Enter username, email, password
   - Confirm password
   - Accept terms & conditions
   - Firebase creates account and Firestore document

2. **Existing Users**:
   - Access Login screen
   - Enter email and password
   - Authenticate with Firebase
   - Load user data and workouts

3. **Session Management**:
   - Auto-redirect to login if not authenticated
   - Auto-redirect to home if already logged in
   - Persistent session using Firebase Auth

## Data Models

### User Model
```dart
- uid: String
- username: String
- email: String
- createdAt: DateTime
- totalWorkouts: int
- totalCaloriesBurned: double
- favoriteWorkoutIds: List<String>
```

### Workout Model
```dart
- id: String
- userId: String
- name: String
- description: String
- exercises: List<WorkoutExercise>
- createdAt: DateTime
- completedAt: DateTime?
- durationMinutes: int
- caloriesBurned: double
- isCompleted: bool
```

### Exercise Model
```dart
- id: String
- name: String
- targetMuscle: String
- equipment: String
- bodyPart: String
- instructions: String
- imageUrl: String?
```

## User Stories Fulfilled

1. ✅ **User Authentication**
   - "As a user, I want to create an account so I can track my fitness progress"
   - Sign up screen with validation

2. ✅ **Secure Login**
   - "As a user, I want to log in securely so I can access my personal data"
   - Firebase authentication with error handling

3. ✅ **Workout History**
   - "As a user, I want to view my workout history so I can track my progress"
   - Recent workouts on home screen, full list in favorites

4. ✅ **Exercise Information**
   - "As a user, I want to see detailed exercise information so I can perform them correctly"
   - Workout detail screen with exercise breakdowns

5. ✅ **Save Favorites**
   - "As a user, I want to save favorite workouts so I can access them quickly"
   - Favorite toggle and favorites screen

6. ✅ **Discover Exercises**
   - "As a user, I want to discover new exercises so I can vary my routine"
   - Explore screen with search and filtering

7. ✅ **Workout Reminders**
   - "As a user, I want to receive workout reminders so I stay consistent"
   - Notification service with scheduling

8. ✅ **Customization**
   - "As a user, I want to customize app settings so I can personalize my experience"
   - Settings screen with theme, units, notifications

9. ✅ **Data Persistence**
   - "As a user, I want my data to persist so I don't lose my progress"
   - Local storage with shared_preferences

## Theme System

### Light Theme
- **Primary**: Indigo (#6366F1)
- **Secondary**: Emerald (#10B981)
- **Accent**: Amber (#F59E0B)
- **Background**: Light gray (#F9FAFB)

### Dark Theme
- **Primary**: Indigo (#6366F1)
- **Secondary**: Emerald (#10B981)
- **Accent**: Amber (#F59E0B)
- **Background**: Dark gray (#111827)

Theme preference persisted in local storage.

## State Management Architecture

### Provider Pattern
- **AuthProvider**: Manages authentication state and user session
- **WorkoutProvider**: Manages workout data and favorites
- **ExerciseProvider**: Manages exercise search and filtering
- **SettingsProvider**: Manages app settings and preferences

All providers use `ChangeNotifier` for reactive updates.

## Navigation Structure

Using `go_router` for declarative routing:

```
/login                 - Authentication
/signup                - Registration
/                      - Home (dashboard)
/explore               - Exercise discovery
/favorites             - Favorite workouts
/profile               - User profile
/settings              - App settings
/workout-detail/:id    - Workout details
```

## Future Enhancement Opportunities

1. **Social Features**
   - Share workouts with friends
   - Leaderboards
   - Workout challenges

2. **Advanced Analytics**
   - Progress charts and graphs
   - Weekly/monthly statistics
   - Personal records tracking

3. **AI Features**
   - Personalized workout recommendations
   - Form checking with camera
   - Auto-generated workout plans

4. **Community**
   - Workout templates
   - User-created workout library
   - Comments and reviews on workouts

5. **Integration**
   - Wearable device sync (Apple Watch, Fit Bit)
   - Google Fit integration
   - Calendar integration

## Troubleshooting

### Firebase Issues
- Ensure `firebase_options.dart` is properly generated
- Check Firebase project credentials
- Verify Firestore database rules

### API Issues
- Verify RapidAPI key is valid
- Check API rate limits (100 requests/month for free tier)
- Ensure device has internet connection

### Notification Issues
- Grant notification permissions
- Verify notification channel configuration
- Check device notification settings

## Testing Credentials

### Sample User Account
- **Email**: test@example.com
- **Password**: TestPass123!
- **Username**: TestUser

*Note: This is a template. Update with real test credentials after Firebase setup.*

## Best Practices Implemented

1. **Code Organization**: Clear separation of concerns with models, services, providers, and screens
2. **Error Handling**: Comprehensive error messages and user feedback
3. **Performance**: Efficient data loading with pagination and caching
4. **UX/UI**: Intuitive navigation, consistent styling, responsive design
5. **Security**: Firebase authentication, secure local storage
6. **Scalability**: Modular architecture for easy feature additions

## Contributing

1. Follow the existing code structure
2. Use meaningful variable and function names
3. Add comments for complex logic
4. Test all features before committing
5. Update documentation for new features

## License

This project is created for educational purposes.

## Support

For issues or questions, please refer to:
- Flutter Documentation: https://flutter.dev/docs
- Firebase Documentation: https://firebase.google.com/docs
- ExerciseDB API: https://rapidapi.com/api-sports/api/api-sports

---

**Version**: 1.0.0  
**Last Updated**: May 6, 2026  
**Built with Flutter & Firebase**
