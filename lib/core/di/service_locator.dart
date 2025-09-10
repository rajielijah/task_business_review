import 'package:get_it/get_it.dart';
import '../repositories/business_repository.dart';
import '../repositories/review_repository.dart';
import '../../services/clean_business_service.dart';
import '../../services/clean_review_service.dart';
import '../../services/auth_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/business_provider.dart';
import '../../providers/review_provider.dart';
import '../../models/business.dart';
import '../../models/review.dart';
import '../../models/search_result.dart';
import '../exceptions/app_exceptions.dart' as app_exceptions;

/// Service locator for dependency injection
class ServiceLocator {
  static final GetIt _instance = GetIt.instance;

  /// Initialize all dependencies
  static Future<void> init() async {
    // Register repositories
    _instance.registerLazySingleton<BusinessRepository>(
      () => MockBusinessRepository(),
    );

    _instance.registerLazySingleton<ReviewRepository>(
      () => MockReviewRepository(),
    );

    // Register services
    _instance.registerLazySingleton<AuthService>(
      () => AuthService(),
    );

    // Register providers with dependencies
    _instance.registerFactory<AuthProvider>(
      () => AuthProvider(_instance<AuthService>()),
    );

    _instance.registerFactory<BusinessProvider>(
      () => BusinessProvider(_instance<BusinessRepository>()),
    );

    _instance.registerFactory<ReviewProvider>(
      () => ReviewProvider(_instance<ReviewRepository>()),
    );
  }

  /// Get instance of type T
  static T get<T extends Object>() => _instance.get<T>();

  /// Reset all dependencies (useful for testing)
  static Future<void> reset() async {
    await _instance.reset();
  }
}

/// Mock business repository implementation
class MockBusinessRepository implements BusinessRepository {
  final CleanBusinessService _service = CleanBusinessService();

  @override
  Future<SearchResult> searchBusinesses(String query, {int page = 1}) async {
    return await _service.searchBusinesses(query, page: page);
  }

  @override
  Future<Business> getBusinessById(String id) async {
    final business = await _service.getBusinessById(id);
    if (business == null) {
      throw const app_exceptions.BusinessNotFoundException(
          'Business not found');
    }
    return business;
  }

  @override
  Future<List<Business>> getNearbyBusinesses(
      double latitude, double longitude) async {
    return await _service.getNearbyBusinesses(latitude, longitude);
  }

  @override
  Future<List<Business>> getPopularBusinesses() async {
    return await _service.getPopularBusinesses();
  }

  @override
  Future<List<Business>> getBusinessesByCategory(String category) async {
    return await _service.getBusinessesByCategory(category);
  }

  @override
  Future<List<String>> getCategories() async {
    return await _service.getCategories();
  }
}

/// Mock review repository implementation
class MockReviewRepository implements ReviewRepository {
  final CleanReviewService _service = CleanReviewService();

  @override
  Future<List<Review>> getReviewsForBusiness(
    String businessId, {
    int page = 1,
    int pageSize = 20,
    String? sortBy,
    String? filterBy,
  }) async {
    return await _service.getReviewsForBusiness(
      businessId,
      page: page,
      minRating: null,
      maxRating: null,
      sortBy: sortBy,
    );
  }

  @override
  Future<Review> getReviewById(String reviewId) async {
    return await _service.getReviewById(reviewId);
  }

  @override
  Future<Review> addReview(Review review) async {
    return await _service.addReview(review);
  }

  @override
  Future<Review> updateReview(Review review) async {
    final updatedReview = await _service.updateReview(
      review.id,
      rating: review.rating,
      comment: review.comment,
      images: review.images,
    );
    if (updatedReview == null) {
      throw const app_exceptions.ReviewNotFoundException('Review not found');
    }
    return updatedReview;
  }

  @override
  Future<void> deleteReview(String reviewId) async {
    return await _service.deleteReviewVoid(reviewId);
  }

  @override
  Future<List<Review>> getReviewsByUser(String userId) async {
    return await _service.getReviewsByUser(userId);
  }

  @override
  Future<Map<String, dynamic>> getReviewStatistics(String businessId) async {
    return await _service.getReviewStatistics(businessId);
  }
}
