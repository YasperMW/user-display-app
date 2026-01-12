import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF8844ff);
  static const Color secondary = Color(0xFF00ff88);
  static const Color error = Color(0xFFff4444);
  static const Color background = Color(0xFF1a1a1f);
  static const Color cardBackground = Color(0xFF25252d);
  static const Color divider = Color(0xFF3a3a45);
  
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFa0a0a0);
  static const Color textTertiary = Color(0xFF808080);
  static const Color textGrey = Color(0xFFd0d0d0);
}

class AppSizes {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 20.0;
  static const double paddingXL = 30.0;
  
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 12.0;
  static const double spacingLarge = 15.0;
  static const double spacingXL = 20.0;
  
  static const double avatarSize = 40.0;
  static const double userNumberSize = 30.0;
  static const double borderRadius = 15.0;
  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusLarge = 25.0;
}

class AppTextStyles {
  static const TextStyle headline = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -1,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 12,
    color: AppColors.textTertiary,
    letterSpacing: 2,
    fontWeight: FontWeight.w300,
  );

  static const TextStyle userName = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle userHandle = TextStyle(
    fontSize: 14,
    color: AppColors.textTertiary,
  );

  static const TextStyle label = TextStyle(
    fontSize: 11,
    color: AppColors.textTertiary,
    letterSpacing: 1,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle value = TextStyle(
    fontSize: 14,
    color: AppColors.textGrey,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle buttonText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle errorTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.error,
  );

  static const TextStyle errorMessage = TextStyle(
    fontSize: 16,
    color: AppColors.textTertiary,
  );
}

class AppStrings {
  static const String appName = 'Qore AI Labs';
  static const String tagline = 'INNOVATE • DEVELOP • IMPLEMENT';
  static const String loadingUsers = 'Loading users...';
  static const String loadingMore = 'Loading more users...';
  static const String noInternet = 'No Internet Connection';
  static const String noInternetMessage = 'Please check your WiFi or mobile data connection and try again.';
  static const String retry = 'Retry';
  static const String searchHint = 'Search users by name, email, or company...';
  static const String noUsersFound = 'No users found.';
  static const String noSearchResults = 'No users match your search.';
  static const String coordinatesHint = 'Coordinates (Tap to open map)';
  static const String companyDetails = 'Company Details';
  static const String catchphrase = 'Catchphrase';
  static const String business = 'Business';
}

class AppConstants {
  static const int pageSize = 5;
  static const int scrollThreshold = 200;
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration requestTimeout = Duration(seconds: 10);
  static const Duration cacheTimeout = Duration(minutes: 5);
  static const String mapUrl = 'https://www.google.com/maps/search/?api=1&query=';
  static const String emailUrl = 'mailto:';
  static const String phoneUrl = 'tel:';
}
