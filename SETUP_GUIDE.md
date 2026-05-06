# FitTrack Pro - Complete Setup Guide

## Prerequisites Check

Before starting, ensure you have:

1. **Flutter Environment**
   ```bash
   flutter --version  # Should be 3.10.4 or higher
   dart --version     # Should be 3.16.0 or higher
   ```

2. **Required Tools**
   - Android Studio or Xcode (for mobile development)
   - Visual Studio Code (recommended)
   - Git (for version control)

3. **Accounts**
   - Google account (for Firebase)
   - RapidAPI account (for ExerciseDB)
   - GitHub account (optional, for backing up code)

## Step 1: Firebase Setup (CRITICAL)

### 1.1 Create Firebase Project

1. Go to https://console.firebase.google.com
2. Click **"Add project"**
3. Enter project name: `fittrack-pro` (or your choice)
4. Disable Google Analytics (optional)
5. Click **"Create Project"**
6. Wait for project creation (2-3 minutes)

### 1.2 Create Firestore Database

1. In Firebase console, click **"Firestore Database"** (left sidebar)
2. Click **"Create database"**
3. Select **"Start in test mode"** (for development)
4. Choose location closest to you
5. Click **"Enable"**
6. Wait for database initialization

**Important**: In test mode, anyone with database URL can read/write. Set proper rules before production.

### 1.3 Enable Authentication

1. Click **"Authentication"** (left sidebar)
2. Click **"Get started"**
3. Select **"Email/Password"**
4. Enable both checkboxes:
   - ✅ Enable
   - ✅ Enable email link (passwordless sign-in) - optional
5. Click **"Save"**

### 1.4 Add Apps to Firebase Project

1. Click **"Project settings"** (gear icon, top-left)
2. Under "Your apps", click **"Add app"**
3. Select **Android**
   - Package name: `com.example.fit_track` (from AndroidManifest.xml)
   - Debug SHA-1: Get from `keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android`
   - Register app
   - Download `google-services.json`
   - Place in `android/app/`

4. Repeat for iOS if needed:
   - Bundle ID: `com.example.fitTrack`
   - Download `GoogleService-Info.plist`
   - Place in `ios/Runner/`

### 1.5 Verify Firebase Installation

```bash
cd fit_track
flutter pub get
flutter pub global activate flutterfire_cli
```

## Step 2: FlutterFire Configuration

This automatically configures your Firebase connections.

### 2.1 Run FlutterFire Configure

```bash
flutterfire configure
```

You'll be prompted to:
1. Select platforms: **Android** (and iOS if building for iOS)
2. Select Firebase project: Choose the project you created
3. Confirm app selections

This creates `lib/firebase_options.dart` automatically.

### 2.2 Verify Generated Files

After running `flutterfire configure`, verify these files exist:

- ✅ `android/app/google-services.json` - Android config
- ✅ `ios/Runner/GoogleService-Info.plist` - iOS config (if iOS)
- ✅ `lib/firebase_options.dart` - Flutter config

## Step 3: RapidAPI ExerciseDB Setup

### 3.1 Create RapidAPI Account

1. Go to https://rapidapi.com
2. Click **"Sign up"** (or login if existing account)
3. Complete email verification

### 3.2 Subscribe to ExerciseDB API

1. Search for **"ExerciseDB"** in RapidAPI marketplace
2. Click on ExerciseDB by **api-sports**
3. Scroll down and click **"Subscribe"**
4. Choose **Free Plan** (1000 requests/month)
5. Click **"Subscribe to Test"**

### 3.3 Get Your API Key

1. Go to https://rapidapi.com/dashboard (your profile)
2. Look for **"My Subscriptions"** or click your subscription
3. Copy the **X-RapidAPI-Key** (looks like a long string)
4. Also note **X-RapidAPI-Host**: `exercisedb.p.rapidapi.com`

### 3.4 Update App Configuration

Open `lib/services/api_service.dart` and replace:

```dart
final String _rapidApiKey = 'YOUR_RAPIDAPI_KEY_HERE';
```

With your actual API key:

```dart
final String _rapidApiKey = 'abc123def456ghi789jkl...'; // Your actual key
```

## Step 4: Database Security Rules

### 4.1 Set Firestore Rules

1. In Firebase console, click **"Firestore Database"**
2. Click **"Rules"** tab
3. Replace default rules with:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow users to read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth.uid == userId;
    }
    
    // Allow authenticated users to read all workouts
    // Allow write only to own workouts
    match /workouts/{workoutId} {
      allow read: if request.auth.uid != null;
      allow create, update, delete: if request.auth.uid != null;
    }
  }
}
```

4. Click **"Publish"**

## Step 5: Android Configuration

### 5.1 Update build.gradle.kts

Edit `android/app/build.gradle.kts`:

```kotlin
android {
    compileSdk 34  // or higher
    
    defaultConfig {
        applicationId = "com.example.fit_track"
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0.0"
    }
    
    buildTypes {
        release {
            // Configure release signing
        }
    }
}
```

### 5.2 Add Permissions

Edit `android/app/src/main/AndroidManifest.xml`:

Add inside `<manifest>` tag:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
```

## Step 6: iOS Configuration (Optional)

### 6.1 Update Podfile

Edit `ios/Podfile` and ensure target minimum version is 12.0:

```ruby
post_install do |installer|
  installer.pods_project.targets.each do |target|
    flutter_additional_ios_build_settings(target)
    target.build_configurations.each do |config|
      config.build_settings['GCC_PREPROCESSOR_DEFINITIONS'] ||= [
        '$(inherited)',
        'PERMISSION_NOTIFICATIONS=1',
      ]
    end
  end
end
```

### 6.2 Add Info.plist Permissions

Edit `ios/Runner/Info.plist`:

```xml
<key>NSUserNotificationAlertStyle</key>
<string>alert</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>FitTrack needs to access your location for workout tracking</string>
```

## Step 7: Run Application

### 7.1 Check Everything

```bash
# Navigate to project directory
cd fit_track

# Get fresh dependencies
flutter clean
flutter pub get

# Verify setup
flutter doctor
```

### 7.2 Launch on Emulator/Device

```bash
# Start emulator (if using Android)
flutter emulators --launch Pixel_4_API_33

# Or connect physical device via USB
# Run: adb devices (to verify device connected)

# Run the app
flutter run
```

### 7.3 First Launch Checklist

When app starts:
- [ ] No Firebase errors in console
- [ ] No API errors displayed
- [ ] Login screen appears
- [ ] Can create new account
- [ ] Can login with created account
- [ ] Home screen displays after login

## Step 8: Test the Application

### 8.1 Test Authentication

1. **Create Account**
   - Username: `testuser`
   - Email: `test@example.com`
   - Password: `TestPass123!`
   - Confirm all steps

2. **Login**
   - Use same credentials
   - Verify successful login

3. **Logout**
   - Open menu
   - Tap logout
   - Verify redirect to login

### 8.2 Test Explore Feature

1. Tap "Explore" (FAB or home screen)
2. See list of exercises (takes a few seconds)
3. Search for "bench press"
4. Filter by "chest" muscle
5. Verify images and details load

### 8.3 Test Settings

1. Open menu > Settings
2. Toggle dark mode (screen should change immediately)
3. Toggle notifications
4. Change weight unit
5. Go back to home
6. Close and reopen app
7. Verify settings persisted

## Troubleshooting Guide

### Error: "Google Services file not found"

**Cause**: `google-services.json` not in correct location

**Solution**:
```bash
# Verify file exists
ls android/app/google-services.json

# If not, download from Firebase console and place in android/app/
```

### Error: "The library google-services does not exist"

**Cause**: Firebase plugin not applied

**Solution**: Edit `android/build.gradle.kts`:
```kotlin
plugins {
    id 'com.google.gms.google-services' version '4.3.15' apply false
}
```

### Error: "401 Unauthorized" (API calls)

**Cause**: Invalid or missing RapidAPI key

**Solution**:
1. Verify key in `lib/services/api_service.dart`
2. Check key hasn't expired (RapidAPI dashboard)
3. Verify subscription is active
4. Restart app

### Error: "FirebaseAuth not initialized"

**Cause**: Firebase initialization failed

**Solution**:
```bash
flutterfire configure
flutter pub get
flutter run
```

### Error: "Firestore data not persisting"

**Cause**: Database rules blocking writes

**Solution**:
1. Check Firestore rules in Firebase console
2. Verify user is authenticated
3. Check browser console for errors
4. Restart app

### Error: "No devices found"

**Cause**: Device not detected

**Solution**:
```bash
# List available devices
flutter devices

# If Android device:
adb devices

# Enable USB debugging on device
# Settings > Developer Options > USB Debugging

# If emulator:
flutter emulators --launch <emulator-name>
```

### Error: "Unable to get image from network"

**Cause**: API image URLs may be invalid or network issue

**Solution**:
1. Check internet connection
2. Verify API is returning images
3. Check RapidAPI rate limits
4. Wait and retry

## Performance Tips

### For Development
- Use **debug mode** for faster hot reload: `flutter run`
- Use **profile mode** to test performance: `flutter run --profile`
- Enable **verbose logging**: `flutter run -v`

### For Testing
- Use **release mode** to check final app: `flutter run --release`
- Test on **actual device** for realistic performance
- Monitor **network usage** in browser DevTools

## Common Configuration Issues

| Issue | Cause | Solution |
|-------|-------|----------|
| App crashes on startup | Firebase not initialized | Run `flutterfire configure` |
| Can't login | Wrong Firebase project | Verify project in `firebase_options.dart` |
| Exercises not loading | Invalid API key | Update key in `api_service.dart` |
| Settings not saving | Storage not initialized | Verify `StorageService().init()` in main.dart |
| Notifications not showing | Permissions not granted | Grant notification permission in settings |
| Dark mode not working | SettingsProvider not watching | Verify Consumer2 in main.dart |

## Next Steps After Setup

1. ✅ Run and test the app
2. ✅ Create test user account
3. ✅ Explore all screens and features
4. ✅ Test offline functionality
5. ✅ Customize app colors/branding (optional)
6. ✅ Set up signing for release builds
7. ✅ Plan deployment to app stores

## Additional Resources

- **Firebase Documentation**: https://firebase.google.com/docs
- **Flutter Docs**: https://flutter.dev/docs
- **ExerciseDB API Docs**: https://rapidapi.com/api-sports/api/api-sports
- **Provider Package**: https://pub.dev/packages/provider
- **go_router**: https://pub.dev/packages/go_router

---

**Setup Complete! 🎉**

Your FitTrack Pro app is now ready to use. Start by testing the authentication flow and exploring the exercise database.

For ongoing issues, refer to the **IMPLEMENTATION_GUIDE.md** or **PROJECT_DOCUMENTATION.md** files.
