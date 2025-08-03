# SmartFare - Gamified Transit App

A Flutter-based mobile application that gamifies public transit by rewarding riders for smart travel choices. SmartFare helps users save money through dynamic pricing awareness and a points-based reward system.

## 🚀 Features

### MVP Features (P1)
- **Trip Planning & Fare Estimation**: Plan routes and see real-time fare prices
- **User Accounts**: Secure authentication with profile management
- **Points & Rewards System**: Earn points for off-peak travel
- **Basic Rewards Redemption**: Convert points to fare discounts
- **Real-Time Fare Display**: See current fare status (Peak/Off-Peak/Super-Saver)
- **Onboarding Flow**: Educational introduction to the app

### Planned Features (P2/P3)
- Gamification elements (badges, achievements)
- Detailed savings dashboard
- Push notifications for fare changes
- Partner rewards catalog
- Social features and leaderboards
- Multi-modal trip planning
- Real-time vehicle crowding information

## 🛠️ Technology Stack

- **Frontend**: Flutter/Dart (iOS & Android)
- **State Management**: BLoC Pattern
- **Backend**: Node.js/Firebase (configurable)
- **Database**: Firestore/DynamoDB
- **Maps**: Flutter Map with GTFS integration
- **Authentication**: Firebase Auth
- **Analytics**: Mixpanel/Firebase Analytics

## 📋 Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0)
- iOS development: Xcode 14+, CocoaPods
- Android development: Android Studio, Android SDK

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/smartfare.git
   cd smartfare
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up Firebase**
   - Create a Firebase project
   - Add iOS and Android apps
   - Download and add configuration files:
     - `ios/Runner/GoogleService-Info.plist`
     - `android/app/google-services.json`

4. **Configure environment variables**
   Create a `.env` file in the root directory:
   ```
   API_BASE_URL=https://api.smartfare.io
   SENTRY_DSN=your_sentry_dsn
   MAPBOX_ACCESS_TOKEN=your_mapbox_token
   ```

5. **Run the app**
   ```bash
   # iOS
   flutter run -d ios
   
   # Android
   flutter run -d android
   ```

## 📁 Project Structure

```
smartfare/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── core/                     # Core functionality
│   │   ├── constants/           # App constants
│   │   ├── errors/              # Error handling
│   │   ├── utils/               # Utility functions
│   │   └── theme/               # App theming
│   ├── data/                    # Data layer
│   │   ├── datasources/         # Remote/Local data sources
│   │   ├── models/              # Data models
│   │   └── repositories/        # Repository implementations
│   ├── domain/                  # Business logic
│   │   ├── entities/            # Business entities
│   │   ├── repositories/        # Repository interfaces
│   │   └── usecases/            # Use cases
│   └── presentation/            # UI layer
│       ├── bloc/                # BLoC state management
│       ├── pages/               # App screens
│       └── widgets/             # Reusable widgets
├── test/                        # Unit and widget tests
├── assets/                      # Images, fonts, etc.
└── docs/                        # Documentation
```

## 🧪 Testing

Run tests with coverage:
```bash
flutter test --coverage
```

Integration tests:
```bash
flutter test integration_test
```

## 📱 Building for Release

### iOS
```bash
flutter build ios --release
```

### Android
```bash
flutter build appbundle --release
```

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📊 Key Metrics

- App performance: < 2s load time
- API response: < 200ms (p95)
- Crash rate: < 0.5%
- User retention: > 60% MAU

## 🔒 Security

- End-to-end encryption for sensitive data
- Secure authentication with JWT tokens
- API rate limiting
- Regular security audits

## 📞 Support

For questions or support:
- Email: support@smartfare.io
- Documentation: [docs.smartfare.io](https://docs.smartfare.io)
- Issues: [GitHub Issues](https://github.com/yourusername/smartfare/issues)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Transit agencies for GTFS data
- Flutter community for excellent packages
- Beta testers for valuable feedback

---

Built with ❤️ for smarter public transit