/// Base exception class for the application
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final dynamic details;

  const AppException(this.message, {this.code, this.details});

  @override
  String toString() => 'AppException: $message';
}

/// Business service related exceptions
class BusinessServiceException extends AppException {
  const BusinessServiceException(super.message, {super.code, super.details});
}

class BusinessNotFoundException extends BusinessServiceException {
  const BusinessNotFoundException(String businessId)
      : super('Business with ID $businessId not found',
            code: 'BUSINESS_NOT_FOUND');
}

class BusinessSearchException extends BusinessServiceException {
  const BusinessSearchException(super.message, {super.code, super.details});
}

/// Review service related exceptions
class ReviewServiceException extends AppException {
  const ReviewServiceException(super.message, {super.code, super.details});
}

class ReviewNotFoundException extends ReviewServiceException {
  const ReviewNotFoundException(String reviewId)
      : super('Review with ID $reviewId not found', code: 'REVIEW_NOT_FOUND');
}

class ReviewValidationException extends ReviewServiceException {
  const ReviewValidationException(super.message, {super.code, super.details});
}

/// Authentication related exceptions
class AuthException extends AppException {
  const AuthException(super.message, {super.code, super.details});
}

class InvalidCredentialsException extends AuthException {
  const InvalidCredentialsException()
      : super('Invalid email or password', code: 'INVALID_CREDENTIALS');
}

class UserNotFoundException extends AuthException {
  const UserNotFoundException(String email)
      : super('User with email $email not found', code: 'USER_NOT_FOUND');
}

class EmailAlreadyExistsException extends AuthException {
  const EmailAlreadyExistsException(String email)
      : super('Email $email is already registered', code: 'EMAIL_EXISTS');
}

/// Network related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code, super.details});
}

class TimeoutException extends NetworkException {
  const TimeoutException(super.message, {super.code, super.details});
}

class NoInternetException extends NetworkException {
  const NoInternetException()
      : super('No internet connection', code: 'NO_INTERNET');
}

/// Validation related exceptions
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code, super.details});
}
