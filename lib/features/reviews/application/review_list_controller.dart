import 'package:flutter/foundation.dart';
import 'package:qoshni/features/reviews/domain/shop_review.dart';

/// A list of reviews read page by page, exactly as the server returned them.
class ReviewListController extends ChangeNotifier {
  ReviewListController(this._fetch);

  static const pageSize = 20;

  final Future<ReviewPage> Function(int limit, int offset) _fetch;

  bool loading = false;
  bool loaded = false;
  bool failed = false;
  bool hasMore = false;
  ReviewSummary summary = const ReviewSummary();
  List<ShopReview> reviews = const [];
  bool _disposed = false;

  Future<void> load() => _read(0);

  Future<void> loadMore() => _read(reviews.length);

  Future<void> _read(int offset) async {
    if (loading) {
      return;
    }
    loading = true;
    failed = false;
    notifyListeners();
    try {
      final page = await _fetch(pageSize, offset);
      final known = {
        if (offset > 0)
          for (final review in reviews) review.reviewId,
      };
      summary = page.summary;
      // A review written meanwhile moves the pages by one.
      reviews = [
        if (offset > 0) ...reviews,
        for (final review in page.reviews)
          if (!known.contains(review.reviewId)) review,
      ];
      hasMore = page.reviews.length == pageSize;
      loaded = true;
    } on ReviewFailure {
      failed = true;
    } finally {
      loading = false;
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  void replace(ShopReview updated) {
    reviews = [
      for (final review in reviews)
        if (review.reviewId == updated.reviewId) updated else review,
    ];
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
