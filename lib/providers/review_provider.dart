import '../models/review.dart';
import '../core/repositories/review_repository.dart';
import '../core/providers/base_provider.dart';
import '../core/constants/app_constants.dart';

class ReviewProvider extends BaseProvider {
  final ReviewRepository _reviewRepository;

  ReviewProvider(this._reviewRepository);

  List<Review> _reviews = [];
  String? _selectedBusinessId;
  double? _minRatingFilter;
  double? _maxRatingFilter;
  String? _sortBy;
  int _currentPage = 1;
  bool _hasMore = true;

  List<Review> get reviews => _reviews;
  String? get selectedBusinessId => _selectedBusinessId;
  double? get minRatingFilter => _minRatingFilter;
  double? get maxRatingFilter => _maxRatingFilter;
  String? get sortBy => _sortBy;
  bool get hasMore => _hasMore;

  Future<void> getReviewsForBusiness(
    String businessId, {
    bool refresh = false,
  }) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _reviews = [];
    }

    if (!_hasMore || isLoading) return;

    _selectedBusinessId = businessId;

    await executeWithLoading(() async {
      final reviews = await _reviewRepository.getReviewsForBusiness(
        businessId,
        page: _currentPage,
        pageSize: AppConstants.defaultPageSize,
        sortBy: _sortBy,
        filterBy: _buildFilterString(),
      );

      if (refresh) {
        _reviews = reviews;
      } else {
        _reviews.addAll(reviews);
      }

      _hasMore = reviews.length >= AppConstants.defaultPageSize;
      _currentPage++;
      notifyListeners();
    });
  }

  Future<void> loadMoreReviews() async {
    if (_selectedBusinessId == null) return;
    await getReviewsForBusiness(_selectedBusinessId!);
  }

  Future<bool> createReview({
    required String businessId,
    required String userId,
    required String userName,
    required String userEmail,
    required String userAvatarUrl,
    required double rating,
    required String comment,
    List<String> images = const [],
  }) async {
    return await executeWithLoading(() async {
      final review = await _reviewRepository.addReview(Review(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        businessId: businessId,
        userId: userId,
        userName: userName,
        userEmail: userEmail,
        userAvatarUrl: userAvatarUrl,
        rating: rating,
        comment: comment,
        images: images,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isVerified: false,
      ));

      _reviews.insert(0, review);
      notifyListeners();
      setSuccess(AppConstants.reviewAddedMessage);
      return true;
    });
  }

  Future<bool> updateReview(
    String reviewId, {
    double? rating,
    String? comment,
    List<String>? images,
  }) async {
    return await executeWithLoading(() async {
      final existingReview = _reviews.firstWhere((r) => r.id == reviewId);
      final updatedReview = existingReview.copyWith(
        rating: rating ?? existingReview.rating,
        comment: comment ?? existingReview.comment,
        images: images ?? existingReview.images,
        updatedAt: DateTime.now(),
      );

      await _reviewRepository.updateReview(updatedReview);

      final index = _reviews.indexWhere((review) => review.id == reviewId);
      if (index != -1) {
        _reviews[index] = updatedReview;
        notifyListeners();
      }
      setSuccess(AppConstants.reviewUpdatedMessage);
      return true;
    });
  }

  Future<bool> deleteReview(String reviewId) async {
    return await executeWithLoading(() async {
      await _reviewRepository.deleteReview(reviewId);
      _reviews.removeWhere((review) => review.id == reviewId);
      notifyListeners();
      setSuccess(AppConstants.reviewDeletedMessage);
      return true;
    });
  }

  void setRatingFilter(double? minRating, double? maxRating) {
    _minRatingFilter = minRating;
    _maxRatingFilter = maxRating;
    if (_selectedBusinessId != null) {
      getReviewsForBusiness(_selectedBusinessId!, refresh: true);
    }
  }

  void setSortBy(String? sortBy) {
    _sortBy = sortBy;
    if (_selectedBusinessId != null) {
      getReviewsForBusiness(_selectedBusinessId!, refresh: true);
    }
  }

  void clearFilters() {
    _minRatingFilter = null;
    _maxRatingFilter = null;
    _sortBy = null;
    if (_selectedBusinessId != null) {
      getReviewsForBusiness(_selectedBusinessId!, refresh: true);
    }
  }

  void clearReviews() {
    _reviews = [];
    _selectedBusinessId = null;
    _currentPage = 1;
    _hasMore = true;
    clearMessages();
    notifyListeners();
  }

  String? _buildFilterString() {
    if (_minRatingFilter != null || _maxRatingFilter != null) {
      final min = _minRatingFilter?.toString() ?? '1';
      final max = _maxRatingFilter?.toString() ?? '5';
      return 'rating:$min-$max';
    }
    return null;
  }
}
