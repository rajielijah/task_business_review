/// Application constants
class AppConstants {
  // UI Constants
  static const double scrollThreshold = 200.0;
  static const double cardElevation = 2.0;
  static const double borderRadius = 12.0;
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Cache Durations
  static const Duration cacheExpiry = Duration(minutes: 5);
  static const Duration longCacheExpiry = Duration(hours: 1);

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  static const int minSearchLength = 2;
  static const int maxSearchResults = 50;

  // Review Constraints
  static const int minReviewLength = 10;
  static const int maxReviewLength = 1000;
  static const int maxReviewImages = 5;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int maxNameLength = 100;
  static const int maxAddressLength = 200;
  static const int maxPhoneLength = 20;

  // Error Messages
  static const String genericErrorMessage =
      'Something went wrong. Please try again.';
  static const String networkErrorMessage =
      'Please check your internet connection.';
  static const String timeoutErrorMessage =
      'Request timed out. Please try again.';
  static const String validationErrorMessage =
      'Please check your input and try again.';

  // Success Messages
  static const String loginSuccessMessage = 'Welcome back!';
  static const String registerSuccessMessage = 'Account created successfully!';
  static const String reviewAddedMessage = 'Review added successfully!';
  static const String reviewUpdatedMessage = 'Review updated successfully!';
  static const String reviewDeletedMessage = 'Review deleted successfully!';

  // Loading Messages
  static const String loadingMessage = 'Loading...';
  static const String searchingMessage = 'Searching...';
  static const String savingMessage = 'Saving...';
  static const String deletingMessage = 'Deleting...';
}
