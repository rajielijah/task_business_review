import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';
import '../exceptions/app_exceptions.dart';

/// Base provider class that provides common functionality for all providers
abstract class BaseProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  String? _successMessage;

  /// Current loading state
  bool get isLoading => _isLoading;

  /// Current error message
  String? get error => _error;

  /// Current success message
  String? get successMessage => _successMessage;

  /// Whether there's an error
  bool get hasError => _error != null;

  /// Whether there's a success message
  bool get hasSuccessMessage => _successMessage != null;

  /// Whether the provider is in a loading state
  bool get isNotLoading => !_isLoading;

  /// Execute an operation with loading state management
  Future<T> executeWithLoading<T>(
    Future<T> Function() operation, {
    String? loadingMessage,
  }) async {
    _setLoading(true);
    _clearMessages();

    try {
      final result = await operation();
      return result;
    } catch (e) {
      _handleError(e);
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  /// Execute an operation with error handling but no loading state
  Future<T> executeWithErrorHandling<T>(
    Future<T> Function() operation,
  ) async {
    _clearMessages();

    try {
      return await operation();
    } catch (e) {
      _handleError(e);
      rethrow;
    }
  }

  /// Set loading state
  void _setLoading(bool loading) {
    if (_isLoading != loading) {
      _isLoading = loading;
      notifyListeners();
    }
  }

  /// Set error message
  void _setError(String error) {
    _error = error;
    _successMessage = null; // Clear success message when error occurs
    notifyListeners();
  }

  /// Set success message
  void _setSuccess(String message) {
    _successMessage = message;
    _error = null; // Clear error when success occurs
    notifyListeners();
  }

  /// Clear all messages
  void _clearMessages() {
    _error = null;
    _successMessage = null;
    notifyListeners();
  }

  /// Handle different types of errors
  void _handleError(dynamic error) {
    if (error is AppException) {
      _setError(error.message);
    } else if (error is FormatException) {
      _setError('Invalid data format. Please try again.');
    } else if (error is TimeoutException) {
      _setError(AppConstants.timeoutErrorMessage);
    } else if (error.toString().toLowerCase().contains('network') ||
        error.toString().toLowerCase().contains('connection')) {
      _setError(AppConstants.networkErrorMessage);
    } else {
      _setError(AppConstants.genericErrorMessage);
    }
  }

  /// Set error message (public method)
  void setError(String error) {
    _setError(error);
  }

  /// Set success message (public method)
  void setSuccess(String message) {
    _setSuccess(message);
  }

  /// Clear error message
  void clearError() {
    if (_error != null) {
      _error = null;
      notifyListeners();
    }
  }

  /// Clear success message
  void clearSuccess() {
    if (_successMessage != null) {
      _successMessage = null;
      notifyListeners();
    }
  }

  /// Clear all messages
  void clearMessages() {
    _clearMessages();
  }

  /// Reset provider state
  void reset() {
    _isLoading = false;
    _error = null;
    _successMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _clearMessages();
    super.dispose();
  }
}
