class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.smartfare.io/v1';
  static const Duration apiTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;
  
  // Sentry Configuration
  static const String sentryDsn = ''; // Add your Sentry DSN here
  
  // Map Configuration
  static const double defaultZoom = 14.0;
  static const double maxZoom = 18.0;
  static const double minZoom = 10.0;
  
  // Cache Configuration
  static const Duration cacheExpiration = Duration(hours: 1);
  static const String cacheBoxName = 'smartfare_cache';
  
  // Points System
  static const int peakHourPoints = 10;
  static const int offPeakPoints = 20;
  static const int weekendPoints = 25;
  static const int earlyBirdPoints = 30;
  static const double pointsToDollarRate = 0.01; // 100 points = $1
  
  // Time Periods
  static const List<int> morningPeakHours = [7, 8, 9];
  static const List<int> eveningPeakHours = [17, 18, 19];
  static const int earlyBirdCutoff = 7; // Before 7 AM
  
  // Gamification
  static const Map<String, int> badgeRequirements = {
    'early_bird': 10, // 10 trips before 7 AM
    'weekend_warrior': 20, // 20 weekend trips
    'off_peak_champion': 50, // 50 off-peak trips
    'green_commuter': 25, // 25 less crowded routes
    'loyalty_legend': 365, // 365 days of transit use
    'savings_master': 100, // Saved $100 through off-peak travel
  };
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String onboardingCompleteKey = 'onboarding_complete';
  static const String selectedThemeKey = 'selected_theme';
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 32;
  static const String emailRegex = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
  
  // Error Messages
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
  static const String networkErrorMessage = 'Please check your internet connection.';
  static const String authErrorMessage = 'Authentication failed. Please login again.';
  
  // Deep Links
  static const String deepLinkScheme = 'smartfare';
  static const String deepLinkHost = 'app';
}