# SmartFare Setup Instructions

## ⚠️ Current Status

The Flutter project structure has been created, but **Flutter is not installed on your system**. You'll need to install Flutter and complete the setup before you can run the app.

## 📋 Prerequisites

1. **macOS Requirements**:
   - macOS 10.14 (Mojave) or later
   - Xcode 14.0 or later
   - CocoaPods 1.10 or later
   - At least 2.8 GB of free disk space

2. **General Requirements**:
   - Git
   - A code editor (VS Code, Android Studio, or IntelliJ)

## 🚀 Step-by-Step Setup

### Step 1: Install Flutter

#### Option A: Using Homebrew (Recommended)
```bash
# Install Flutter
brew install --cask flutter

# Verify installation
flutter doctor
```

#### Option B: Manual Installation
```bash
# Clone Flutter repository
cd ~
git clone https://github.com/flutter/flutter.git -b stable

# Add Flutter to PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.zshrc
source ~/.zshrc

# Verify installation
flutter doctor
```

### Step 2: Install Platform Dependencies

#### For iOS Development:
```bash
# Install Xcode from App Store, then:
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch

# Install CocoaPods
sudo gem install cocoapods
```

#### For Android Development:
1. Download [Android Studio](https://developer.android.com/studio)
2. Install Android SDK through Android Studio
3. Accept Android licenses:
```bash
flutter doctor --android-licenses
```

### Step 3: Complete Flutter Project Setup

Navigate to your SmartFare project directory and run:

```bash
cd /Users/alexo/WebstormProjects/smartfare

# Create platform-specific files
flutter create --org com.smartfare --project-name smartfare_app --platforms ios,android .

# Get dependencies
flutter pub get

# iOS specific setup
cd ios && pod install && cd ..
```

### Step 4: Set Up Your IDE

#### VS Code:
1. Install the Flutter extension
2. Install the Dart extension
3. Open the project folder

#### Android Studio/IntelliJ:
1. Install Flutter and Dart plugins
2. Open the project
3. Configure Flutter SDK path

### Step 5: Run the App

```bash
# Check connected devices
flutter devices

# Run on iOS Simulator
open -a Simulator
flutter run

# Run on Android Emulator
# (First create an emulator in Android Studio)
flutter run

# Run on physical device
# (Connect device with USB debugging enabled)
flutter run
```

## 🔧 Troubleshooting

### Common Issues:

1. **"Flutter command not found"**
   - Make sure Flutter is in your PATH
   - Run `source ~/.zshrc` or restart terminal

2. **"No devices available"**
   - For iOS: Open Simulator app manually
   - For Android: Create emulator in Android Studio
   - Check device connection with `flutter devices`

3. **CocoaPods issues on iOS**
   ```bash
   cd ios
   pod repo update
   pod install --repo-update
   ```

4. **Build failures**
   ```bash
   flutter clean
   flutter pub get
   cd ios && pod install && cd ..
   flutter run
   ```

## ✅ Verify Setup

Run `flutter doctor -v` and ensure you see checkmarks for:
- ✓ Flutter
- ✓ Android toolchain (for Android development)
- ✓ Xcode (for iOS development)
- ✓ Chrome (for web development)
- ✓ Android Studio
- ✓ VS Code or IntelliJ
- ✓ Connected device

## 🎯 Next Steps

Once setup is complete:

1. **Run the app**: `flutter run`
2. **Run tests**: `flutter test`
3. **Check code quality**: `flutter analyze`

The app should launch with:
- Animated splash screen
- Onboarding flow
- Basic navigation structure
- Placeholder screens for all features

## 📱 What You'll See

1. **Splash Screen**: SmartFare logo with animation
2. **Onboarding**: Three screens explaining the app
3. **Login Screen**: Basic login UI (not functional yet)
4. **Main App**: Bottom navigation with four tabs:
   - Home (Dashboard)
   - Plan Trip
   - Rewards
   - Profile

## 🔗 Useful Commands

```bash
# Run app with verbose output
flutter run -v

# Run on specific device
flutter run -d [device_id]

# Build APK for Android
flutter build apk

# Build for iOS (requires Mac)
flutter build ios

# Run tests with coverage
flutter test --coverage

# Format code
dart format .

# Analyze code
flutter analyze
```

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Flutter Samples](https://flutter.github.io/samples/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Flutter YouTube Channel](https://www.youtube.com/flutterdev)

---

**Note**: After completing the setup, refer to the Development Guide (`/docs/development-guide.md`) for coding guidelines and best practices.