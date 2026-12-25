import 'package:qoshni/features/reviews/domain/shop_review.dart';

ShopReview review(String id, {int rating = 4, String? text, String? reply, bool hidden = false}) =>
    ShopReview.fromJson({
      'review_id': id,
      'rating': rating,
      'text': text,
      'created_at': '2026-12-20T09:30:00Z',
      'reply_text': reply,
      if (hidden) 'status': 'hidden',
    });

class FakeReviews implements ReviewRepository {
  FakeReviews(this.all);

  List<ShopReview> all;
  int? failWith;
  final List<String> calls = [];

  void _call(String call) {
    if (failWith != null) {
      throw ReviewFailure('failed', statusCode: failWith);
    }
    calls.add(call);
  }

  ReviewPage _page(int limit, int offset) => ReviewPage(
        summary: ReviewSummary(count: all.length, average: all.isEmpty ? null : 4.3),
        reviews: all.skip(offset).take(limit).toList(),
      );

  @override
  Future<ReviewPage> shopReviews({
    required String businessStableId,
    required int limit,
    required int offset,
  }) async {
    _call('shop:$businessStableId:$offset');
    return _page(limit, offset);
  }

  @override
  Future<ReviewPage> businessReviews({
    required String accessToken,
    required String businessId,
    required int limit,
    required int offset,
  }) async {
    _call('business:$businessId:$offset');
    return _page(limit, offset);
  }

  @override
  Future<ShopReview> reply({
    required String accessToken,
    required String businessId,
    required String reviewId,
    required String text,
  }) async {
    _call('reply:$businessId:$reviewId:$text');
    return review(reviewId, reply: text);
  }

  @override
  Future<void> report({
    required String accessToken,
    required ReportTarget target,
    required String targetId,
    required ReportReason reason,
    String? text,
  }) async =>
      _call('report:${target.wireValue}:$targetId:${reason.wireValue}:$text');
}
