import '../models/review.dart';

class ReviewService {
  static final List<Review> _mockReviews = [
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
          'Amazing coffee and great atmosphere! The baristas are friendly and the pastries are delicious.',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      images: [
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
          'Good coffee but a bit pricey. The wifi is fast and it\'s a great place to work.',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
      images: [],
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
          'Love the seasonal drinks! The staff is knowledgeable about coffee and very helpful.',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
      updatedAt: DateTime.now().subtract(const Duration(days: 7)),
      images: [],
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
          'Great pizza with fresh ingredients. The crust is perfect and the service is quick.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      images: [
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
          'Pizza was okay but took longer than expected. The ambiance is nice though.',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      images: [],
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
      images: [
        'https://images.unsplash.com/photo-1579584425555-c3ce17fd1871?w=400'
      ],
      isVerified: true,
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
      await Future.delayed(const Duration(milliseconds: 400));

      var reviews = _mockReviews
          .where((review) => review.businessId == businessId)
          .toList();

      if (minRating != null) {
        reviews =
            reviews.where((review) => review.rating >= minRating).toList();
      }
      if (maxRating != null) {
        reviews =
            reviews.where((review) => review.rating <= maxRating).toList();
      }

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
          reviews.sort((a, b) =>
              b.createdAt.compareTo(a.createdAt)); // Default to newest
      }

      final startIndex = (page - 1) * limit;
      final endIndex = (startIndex + limit).clamp(0, reviews.length);
      return reviews.sublist(startIndex, endIndex);
    } catch (e) {
      throw Exception('Failed to get reviews: $e');
    }
  }

  Future<Review?> createReview({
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
      await Future.delayed(const Duration(milliseconds: 600));

      final review = Review(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        businessId: businessId,
        userId: userId,
        userName: userName,
        userEmail: userEmail,
        userAvatarUrl: userAvatarUrl,
        rating: rating,
        comment: comment,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        images: images,
        isVerified: false,
      );

      _mockReviews.add(review);
      return review;
    } catch (e) {
      throw Exception('Failed to create review: $e');
    }
  }

  Future<Review?> updateReview(
    String reviewId, {
    double? rating,
    String? comment,
    List<String>? images,
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final index = _mockReviews.indexWhere((review) => review.id == reviewId);
      if (index == -1) return null;

      final updatedReview = _mockReviews[index].copyWith(
        rating: rating,
        comment: comment,
        images: images,
        updatedAt: DateTime.now(),
      );

      _mockReviews[index] = updatedReview;
      return updatedReview;
    } catch (e) {
      throw Exception('Failed to update review: $e');
    }
  }

  Future<bool> deleteReview(String reviewId) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));

      final index = _mockReviews.indexWhere((review) => review.id == reviewId);
      if (index == -1) return false;

      _mockReviews.removeAt(index);
      return true;
    } catch (e) {
      throw Exception('Failed to delete review: $e');
    }
  }

  Future<double> getAverageRating(String businessId) async {
    try {
      final reviews = _mockReviews
          .where((review) => review.businessId == businessId)
          .toList();
      if (reviews.isEmpty) return 0.0;

      final totalRating =
          reviews.fold(0.0, (sum, review) => sum + review.rating);
      return totalRating / reviews.length;
    } catch (e) {
      return 0.0;
    }
  }

  Future<int> getReviewCount(String businessId) async {
    try {
      return _mockReviews
          .where((review) => review.businessId == businessId)
          .length;
    } catch (e) {
      return 0;
    }
  }
}
