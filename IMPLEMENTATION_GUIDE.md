# FitTrack Pro - Implementation Guide

## Quick Start Checklist

### Phase 1: Project Setup (5-10 minutes)
- [ ] Navigate to project directory: `cd fit_track`
- [ ] Get dependencies: `flutter pub get`
- [ ] Run Flutter doctor: `flutter doctor` (verify all requirements)

### Phase 2: Firebase Configuration (10-15 minutes)
- [ ] Create Firebase project at https://console.firebase.google.com
- [ ] Create Firestore database (Start in test mode)
- [ ] Enable Authentication > Email/Password
- [ ] Run: `flutterfire configure`
  - Select Android/iOS/Web as needed
  - Choose your Firebase project
  - Follow CLI prompts
- [ ] Verify `lib/firebase_options.dart` is generated

### Phase 3: API Configuration (5 minutes)
- [ ] Create RapidAPI account: https://rapidapi.com
- [ ] Subscribe to ExerciseDB API (free tier available)
- [ ] Copy your API key
- [ ] Update `lib/services/api_service.dart`:
  ```dart
  final String _rapidApiKey = 'YOUR_API_KEY_HERE';
  ```

### Phase 4: Build & Run (5 minutes)
- [ ] Connect device or start emulator
- [ ] Run: `flutter run`
- [ ] Test authentication flow

## Installation & Running

### Prerequisites
```bash
# Check Flutter installation
flutter --version
flutter doctor

# Required versions
Flutter 3.10.4+
Dart 3.16.0+
```

### Step-by-Step Installation

1. **Clone/Navigate to Project**
   ```bash
   cd "e:\android apps\FitTrack Pro - Personal Fitness & Workout Tracker\fit_track"
   ```

2. **Get Flutter Dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase** (IMPORTANT)
   ```bash
   flutter pub global activate flutterfire_cli
   flutterfire configure
   ```
   This will:
   - Create `firebase_options.dart`
   - Update Android and iOS configuration
   - Enable required plugins

4. **Configure ExerciseDB API**
   Edit `lib/services/api_service.dart` and replace:
   ```dart
   final String _rapidApiKey = 'YOUR_RAPIDAPI_KEY_HERE';
   final String _rapidApiHost = 'exercisedb.p.rapidapi.com';
   ```

5. **Set Build Configuration** (Android)
   
   Update `android/app/build.gradle.kts`:
   ```kotlin
   android {
       compileSdk 34  // Update if needed
       
       defaultConfig {
           targetSdk 34  // Update if needed
           minSdk 21
       }
   }
   ```

6. **Run the App**
   ```bash
   # For Android
   flutter run
   
   # For iOS
   flutter run -d ios
   
   # For Web
   flutter run -d web
   ```

## Feature Testing Guide

### 1. Authentication Flow
**Test Sign Up:**
1. Tap "Sign Up" on login screen
2. Enter username, email, password
3. Confirm all fields
4. Accept terms
5. Verify account created in Firebase

**Test Login:**
1. Use credentials from signup
2. Verify redirection to home screen
3. Check user name displayed

**Test Logout:**
1. Open menu (hamburger icon)
2. Tap logout
3. Confirm redirect to login screen

### 2. Home Screen
**Test Dashboard:**
1. Check app logo/title visible
2. Verify greeting shows username
3. Check stats cards (workouts, calories)
4. Verify recent workouts list
5. Test FAB button navigation to Explore

### 3. Explore Screen
**Test Exercise Discovery:**
1. View list of exercises
2. Search by name (test different queries)
3. Filter by muscle (chest, back, etc.)
4. Verify exercise images load
5. Check exercise details display

### 4. Profile & Favorites
**Test Profile:**
1. Open menu > Profile
2. Verify user information displayed
3. Check statistics update
4. Verify member since date

**Test Favorites:**
1. Add workouts to favorites (heart icon)
2. Navigate to Favorites screen
3. Verify favorited items show
4. Remove from favorites
5. Verify removal

### 5. Settings
**Test Settings:**
1. Open menu > Settings
2. Toggle dark mode (verify theme changes immediately)
3. Toggle notifications
4. Change weight units (kg/lbs)
5. Verify "Clear Data" shows confirmation
6. Test navigation back to home

### 6. Notifications
**Test Notifications:**
1. Ensure notifications enabled in settings
2. Grant notification permissions
3. Verify notification channel created
4. Test local notification display

## Debugging Tips

### Common Issues & Solutions

**Issue: Firebase initialization fails**
```
Solution:
1. Run: flutterfire configure
2. Verify google-services.json exists (Android)
3. Check Firebase project credentials
4. Ensure Firestore is created
```

**Issue: API calls return 401 Unauthorized**
```
Solution:
1. Verify RapidAPI key is correct
2. Check key hasn't expired
3. Verify API rate limits
4. Ensure correct header format
```

**Issue: Workouts not persisting**
```
Solution:
1. Verify shared_preferences initialized
2. Check storage permissions granted
3. Test on physical device (emulator sometimes has issues)
4. Clear app cache: flutter clean
```

**Issue: Dark theme not persisting**
```
Solution:
1. Verify SettingsProvider loads correctly
2. Check shared_preferences initialization
3. Ensure Consumer2 watching SettingsProvider
```

### Debug Commands

```bash
# Verbose logging
flutter run -v

# Clean build
flutter clean
flutter pub get
flutter run

# Check available devices
flutter devices

# Run on specific device
flutter run -d <device-id>

# Profile mode (better performance)
flutter run --profile

# Release mode
flutter run --release

# Check code issues
flutter analyze

# Format code
flutter format .

# Run tests
flutter test
```

## Performance Optimization

### Current Implementations
- ✅ Image caching with `cached_network_image`
- ✅ Pagination support for large datasets
- ✅ Efficient state management with Provider
- ✅ Local data persistence to reduce API calls
- ✅ Lazy loading of screens

### Additional Optimizations (Future)
1. **Implement pagination** in exercise list
2. **Add offline support** with Hive/SQLite
3. **Optimize images** on API responses
4. **Add lazy image loading** placeholders
5. **Implement repository pattern** for data access

## Distribution & Deployment

### Android Release Build
```bash
# Generate release APK
flutter build apk --release

# Generate App Bundle (for Play Store)
flutter build appbundle --release

# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS Release Build
```bash
# Generate iOS release
flutter build ios --release

# Build archive for TestFlight
flutter build ipa --release
```

### Play Store Release Checklist
- [ ] Update version in `pubspec.yaml`
- [ ] Add privacy policy URL
- [ ] Create app listing
- [ ] Add screenshots
- [ ] Add description and release notes
- [ ] Review permissions
- [ ] Sign app
- [ ] Upload to Play Store

## Environment Variables (Optional)

Create `.env` file for sensitive configuration:
```
FIREBASE_PROJECT_ID=your-project-id
RAPIDAPI_KEY=your-api-key
RAPIDAPI_HOST=exercisedb.p.rapidapi.com
```

Load using `flutter_dotenv` package (add if needed).

## Firestore Database Rules

Place in Firestore Security Rules for public read, authenticated write:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    match /workouts/{document=**} {
      allow read, write: if request.auth.uid != null;
    }
  }
}
```

## Notification Setup

### Android
Notifications configured automatically via `flutter_local_notifications`.

Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

### iOS
Add to `ios/Runner/Info.plist`:
```xml
<key>NSUserNotificationAlertStyle</key>
<string>alert</string>
```

## Testing Scenarios

### Scenario 1: New User Onboarding
1. Launch app (auto-redirect to login)
2. Tap "Sign Up"
3. Create account
4. Verify redirection to home
5. Check empty states on all screens

### Scenario 2: Workout Tracking
1. Login with existing account
2. Navigate to Explore
3. Select an exercise
4. Add to favorites
5. View in Favorites screen

### Scenario 3: Settings Customization
1. Open Settings
2. Enable dark mode
3. Change weight unit
4. Disable notifications
5. Logout and verify settings persisted

### Scenario 4: Offline Usage
1. Disable internet
2. App should still load cached data
3. Workouts and favorites accessible
4. Try API call (should show error gracefully)

## Support & Troubleshooting

### Resources
- **Flutter Docs**: https://flutter.dev/docs
- **Firebase Help**: https://firebase.google.com/support
- **ExerciseDB API**: https://rapidapi.com/api-sports/api/api-sports/details
- **Stack Overflow**: Tag questions with `flutter` and `firebase`

### Getting Help
1. Check error logs: `flutter run -v`
2. Verify all setup steps completed
3. Search GitHub issues
4. Post on Flutter community forum

## Next Steps

1. **Run the app** and test all features
2. **Configure Firebase** properly
3. **Add your RapidAPI key**
4. **Customize** app colors/branding
5. **Deploy** to Play Store/App Store

---

**Happy Coding! 🚀**
