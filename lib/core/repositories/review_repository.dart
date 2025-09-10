import '../../models/review.dart';

/// Abstract repository for review data operations
abstract class ReviewRepository {
  /// Get reviews for a specific business
  Future<List<Review>> getReviewsForBusiness(
    String businessId, {
    int page = 1,
    int pageSize = 20,
    String? sortBy,
    String? filterBy,
  });

  /// Get review by ID
  Future<Review> getReviewById(String reviewId);

  /// Add a new review
  Future<Review> addReview(Review review);

  /// Update an existing review
  Future<Review> updateReview(Review review);

  /// Delete a review
  Future<void> deleteReview(String reviewId);

  /// Get reviews by user
  Future<List<Review>> getReviewsByUser(String userId);

  /// Get review statistics for a business
  Future<Map<String, dynamic>> getReviewStatistics(String businessId);
}
