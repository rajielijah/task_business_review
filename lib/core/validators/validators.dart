import '../constants/app_constants.dart';
import '../exceptions/app_exceptions.dart';

/// Input validation utilities
class Validators {
  /// Email validation
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email is required';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length > AppConstants.maxNameLength) {
      return 'Email is too long';
    }

    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(trimmedValue)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  /// Password validation
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < AppConstants.minPasswordLength) {
      return 'Password must be at least ${AppConstants.minPasswordLength} characters';
    }

    if (value.length > AppConstants.maxPasswordLength) {
      return 'Password is too long';
    }

    return null;
  }

  /// Name validation
  static String? name(String? value, {String fieldName = 'Name'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length > AppConstants.maxNameLength) {
      return '$fieldName is too long';
    }

    if (trimmedValue.length < 2) {
      return '$fieldName must be at least 2 characters';
    }

    return null;
  }

  /// Phone validation
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length > AppConstants.maxPhoneLength) {
      return 'Phone number is too long';
    }

    // Basic phone validation (allows various formats)
    final phoneRegex = RegExp(r'^[\+]?[0-9\s\-\(\)]{7,}$');
    if (!phoneRegex.hasMatch(trimmedValue)) {
      return 'Please enter a valid phone number';
    }

    return null;
  }

  /// Address validation
  static String? address(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address is required';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length > AppConstants.maxAddressLength) {
      return 'Address is too long';
    }

    if (trimmedValue.length < 10) {
      return 'Please enter a complete address';
    }

    return null;
  }

  /// Search query validation
  static String? searchQuery(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Search query is required';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length < AppConstants.minSearchLength) {
      return 'Search query must be at least ${AppConstants.minSearchLength} characters';
    }

    return null;
  }

  /// Review text validation
  static String? reviewText(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Review text is required';
    }

    final trimmedValue = value.trim();
    if (trimmedValue.length < AppConstants.minReviewLength) {
      return 'Review must be at least ${AppConstants.minReviewLength} characters';
    }

    if (trimmedValue.length > AppConstants.maxReviewLength) {
      return 'Review is too long (max ${AppConstants.maxReviewLength} characters)';
    }

    return null;
  }

  /// Rating validation
  static String? rating(double? value) {
    if (value == null) {
      return 'Rating is required';
    }

    if (value < 1.0 || value > 5.0) {
      return 'Rating must be between 1 and 5';
    }

    return null;
  }

  /// URL validation
  static String? url(String? value, {String fieldName = 'URL'}) {
    if (value == null || value.trim().isEmpty) {
      return null; // Optional field
    }

    final trimmedValue = value.trim();
    try {
      final uri = Uri.parse(trimmedValue);
      if (!uri.hasScheme || (!uri.scheme.startsWith('http'))) {
        return 'Please enter a valid $fieldName (http/https)';
      }
      return null;
    } catch (e) {
      return 'Please enter a valid $fieldName';
    }
  }

  /// Validate business data
  static void validateBusinessData({
    required String name,
    required String address,
    required String phone,
    required String website,
    required double rating,
  }) {
    final nameError = Validators.name(name);
    if (nameError != null) throw ValidationException(nameError);

    final addressError = Validators.address(address);
    if (addressError != null) throw ValidationException(addressError);

    final phoneError = Validators.phone(phone);
    if (phoneError != null) throw ValidationException(phoneError);

    final websiteError = Validators.url(website, fieldName: 'Website');
    if (websiteError != null) throw ValidationException(websiteError);

    final ratingError = Validators.rating(rating);
    if (ratingError != null) throw ValidationException(ratingError);
  }

  /// Validate review data
  static void validateReviewData({
    required String text,
    required double rating,
    required String businessId,
  }) {
    final textError = Validators.reviewText(text);
    if (textError != null) throw ReviewValidationException(textError);

    final ratingError = Validators.rating(rating);
    if (ratingError != null) throw ReviewValidationException(ratingError);

    if (businessId.trim().isEmpty) {
      throw const ReviewValidationException('Business ID is required');
    }
  }
}
