class AppConfig {
  static const String appName = 'Google Reviews MVP';
  static const String appVersion = '1.0.0';

  static const bool useMockData = true;
  static const int mockDataDelayMs = 500; 

  static const int defaultPageSize = 10;
  static const int maxPageSize = 50;

  static const int minSearchLength = 2;
  static const int maxSearchResults = 100;

  static const int maxReviewLength = 1000;
  static const int minReviewLength = 10;

  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const double defaultPadding = 16.0;
}
