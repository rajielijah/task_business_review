import '../models/review.dart';
import '../config/app_config.dart';

class CleanReviewService {
  static final List<Review> _reviews = [
    Review(
      id: '1',
      businessId: '1',
      userId: 'user1',
      userName: 'John Doe',
      userEmail: 'john@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100',
      rating: 5.0,
      comment:
          'Amazing coffee and great atmosphere! The baristas are friendly and the pastries are delicious. Highly recommend the cappuccino.',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      images: const [
        'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=400'
      ],
      isVerified: true,
    ),
    Review(
      id: '2',
      businessId: '1',
      userId: 'user2',
      userName: 'Jane Smith',
      userEmail: 'jane@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100',
      rating: 4.0,
      comment:
          'Good coffee but a bit pricey. The wifi is fast and it\'s a great place to work. Staff is helpful.',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      images: const [],
      isVerified: true,
    ),
    Review(
      id: '3',
      businessId: '1',
      userId: 'user3',
      userName: 'Mike Johnson',
      userEmail: 'mike@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
      rating: 4.5,
      comment:
          'Love the seasonal drinks! The staff is knowledgeable about coffee and very helpful. Great ambiance.',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now().subtract(const Duration(days: 7)),
      images: const [],
      isVerified: false,
    ),
    Review(
      id: '4',
      businessId: '2',
      userId: 'user4',
      userName: 'Sarah Wilson',
      userEmail: 'sarah@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100',
      rating: 4.2,
      comment:
          'Great pizza with fresh ingredients. The crust is perfect and the service is quick. Family-friendly place.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      images: const [
        'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=400'
      ],
      isVerified: true,
    ),
    Review(
      id: '5',
      businessId: '2',
      userId: 'user5',
      userName: 'David Brown',
      userEmail: 'david@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100',
      rating: 3.5,
      comment:
          'Pizza was okay but took longer than expected. The ambiance is nice though. Would try again.',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      images: const [],
      isVerified: true,
    ),
    Review(
      id: '6',
      businessId: '3',
      userId: 'user6',
      userName: 'Lisa Davis',
      userEmail: 'lisa@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=100',
      rating: 5.0,
      comment:
          'Outstanding sushi! The fish is incredibly fresh and the presentation is beautiful. Highly recommend!',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      updatedAt: DateTime.now().subtract(const Duration(days: 4)),
      images: const [
        'https://images.unsplash.com/photo-1579584425555-c3ce17fd1871?w=400'
      ],
      isVerified: true,
    ),
    Review(
      id: '7',
      businessId: '3',
      userId: 'user7',
      userName: 'Alex Chen',
      userEmail: 'alex@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100',
      rating: 4.8,
      comment:
          'Authentic Japanese experience. The chef\'s special rolls are amazing. Great service and atmosphere.',
      createdAt: DateTime.now().subtract(const Duration(days: 6)),
      updatedAt: DateTime.now().subtract(const Duration(days: 6)),
      images: const [],
      isVerified: true,
    ),
    Review(
      id: '8',
      businessId: '4',
      userId: 'user8',
      userName: 'Emma Taylor',
      userEmail: 'emma@example.com',
      userAvatarUrl:
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100',
      rating: 4.0,
      comment:
          'Solid burger joint. The fries are crispy and the milkshakes are thick. Good value for money.',
      createdAt: DateTime.now().subtract(const Duration(days: 8)),
      updatedAt: DateTime.now().subtract(const Duration(days: 8)),
      images: const [],
      isVerified: false,
    ),
  ];

  Future<List<Review>> getReviewsForBusiness(
    String businessId, {
    int page = 1,
    int limit = 10,
    double? minRating,
    double? maxRating,
    String? sortBy,
  }) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      var reviews =
          _reviews.where((review) => review.businessId == businessId).toList();

      if (minRating != null) {
        reviews =
            reviews.where((review) => review.rating >= minRating).toList();
      }
      if (maxRating != null) {
        reviews =
            reviews.where((review) => review.rating <= maxRating).toList();
      }

      reviews = _sortReviews(reviews, sortBy);

      final startIndex = (page - 1) * limit;
      final endIndex = (startIndex + limit).clamp(0, reviews.length);

      return reviews.sublist(startIndex, endIndex);
    } catch (e) {
      throw ReviewServiceException('Failed to get reviews');
    }
  }

  Future<Review> createReview({
    required String businessId,
    required String userId,
    required String userName,
    required String userEmail,
    required String userAvatarUrl,
    required double rating,
    required String comment,
    List<String> images = const [],
  }) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      if (rating < 1.0 || rating > 5.0) {
        throw ReviewValidationException('Rating must be between 1.0 and 5.0');
      }

      if (comment.length < AppConfig.minReviewLength) {
        throw ReviewValidationException(
            'Comment must be at least ${AppConfig.minReviewLength} characters');
      }

      if (comment.length > AppConfig.maxReviewLength) {
        throw ReviewValidationException(
            'Comment must be less than ${AppConfig.maxReviewLength} characters');
      }

      final review = Review(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        businessId: businessId,
        userId: userId,
        userName: userName,
        userEmail: userEmail,
        userAvatarUrl: userAvatarUrl,
        rating: rating,
        comment: comment.trim(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        images: images,
        isVerified: false,
      );

      _reviews.add(review);
      return review;
    } catch (e) {
      if (e is ReviewValidationException) rethrow;
      throw ReviewServiceException('Failed to create review');
    }
  }

  Future<Review?> updateReview(
    String reviewId, {
    double? rating,
    String? comment,
    List<String>? images,
  }) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      final index = _reviews.indexWhere((review) => review.id == reviewId);
      if (index == -1) {
        throw ReviewNotFoundException('Review with ID $reviewId not found');
      }

      if (rating != null && (rating < 1.0 || rating > 5.0)) {
        throw ReviewValidationException('Rating must be between 1.0 and 5.0');
      }

      if (comment != null) {
        if (comment.length < AppConfig.minReviewLength) {
          throw ReviewValidationException(
              'Comment must be at least ${AppConfig.minReviewLength} characters');
        }
        if (comment.length > AppConfig.maxReviewLength) {
          throw ReviewValidationException(
              'Comment must be less than ${AppConfig.maxReviewLength} characters');
        }
      }

      final updatedReview = _reviews[index].copyWith(
        rating: rating,
        comment: comment?.trim(),
        images: images,
        updatedAt: DateTime.now(),
      );

      _reviews[index] = updatedReview;
      return updatedReview;
    } catch (e) {
      if (e is ReviewValidationException || e is ReviewNotFoundException) {
        rethrow;
      }
      throw ReviewServiceException('Failed to update review');
    }
  }

  Future<bool> deleteReview(String reviewId) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      final index = _reviews.indexWhere((review) => review.id == reviewId);
      if (index == -1) {
        return false;
      }

      _reviews.removeAt(index);
      return true;
    } catch (e) {
      throw ReviewServiceException('Failed to delete review');
    }
  }

  Future<void> deleteReviewVoid(String reviewId) async {
    await deleteReview(reviewId);
  }

  Future<Review> getReviewById(String reviewId) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      final review = _reviews.firstWhere((review) => review.id == reviewId);
      return review;
    } catch (e) {
      throw ReviewNotFoundException(reviewId);
    }
  }

  Future<Review> addReview(Review review) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      _reviews.insert(0, review);
      return review;
    } catch (e) {
      throw ReviewServiceException('Failed to add review');
    }
  }

  Future<double> getAverageRating(String businessId) async {
    try {
      final reviews =
          _reviews.where((review) => review.businessId == businessId).toList();
      if (reviews.isEmpty) return 0.0;

      final totalRating =
          reviews.fold(0.0, (sum, review) => sum + review.rating);
      return totalRating / reviews.length;
    } catch (e) {
      throw ReviewServiceException('Failed to get average rating');
    }
  }

  Future<int> getReviewCount(String businessId) async {
    try {
      return _reviews.where((review) => review.businessId == businessId).length;
    } catch (e) {
      throw ReviewServiceException('Failed to get review count');
    }
  }

  Future<List<Review>> getReviewsByUser(String userId) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      return _reviews.where((review) => review.userId == userId).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (e) {
      throw ReviewServiceException('Failed to get user reviews');
    }
  }

  Future<Map<String, dynamic>> getReviewStatistics(String businessId) async {
    try {
      await Future.delayed(
          const Duration(milliseconds: AppConfig.mockDataDelayMs));

      final reviews =
          _reviews.where((review) => review.businessId == businessId).toList();

      if (reviews.isEmpty) {
        return {
          'totalReviews': 0,
          'averageRating': 0.0,
          'ratingDistribution': <int, int>{},
        };
      }

      final totalReviews = reviews.length;
      final averageRating =
          reviews.fold(0.0, (sum, review) => sum + review.rating) /
              totalReviews;

      final ratingDistribution = <int, int>{};
      for (final review in reviews) {
        final rating = review.rating.round();
        ratingDistribution[rating] = (ratingDistribution[rating] ?? 0) + 1;
      }

      return {
        'totalReviews': totalReviews,
        'averageRating': averageRating,
        'ratingDistribution': ratingDistribution,
      };
    } catch (e) {
      throw ReviewServiceException('Failed to get review statistics');
    }
  }

  List<Review> _sortReviews(List<Review> reviews, String? sortBy) {
    switch (sortBy) {
      case 'newest':
        reviews.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'oldest':
        reviews.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case 'highest_rating':
        reviews.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'lowest_rating':
        reviews.sort((a, b) => a.rating.compareTo(b.rating));
        break;
      default:
        reviews.sort(
            (a, b) => b.createdAt.compareTo(a.createdAt)); // Default to newest
    }
    return reviews;
  }
}

class ReviewServiceException implements Exception {
  final String message;
  ReviewServiceException(this.message);

  @override
  String toString() => 'ReviewServiceException: $message';
}

class ReviewNotFoundException implements Exception {
  final String message;
  ReviewNotFoundException(this.message);

  @override
  String toString() => 'ReviewNotFoundException: $message';
}

class ReviewValidationException implements Exception {
  final String message;
  ReviewValidationException(this.message);

  @override
  String toString() => 'ReviewValidationException: $message';
}
