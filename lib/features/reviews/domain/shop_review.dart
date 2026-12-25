/// Longest review, answer or report text the server accepts.
const reviewTextMaxLength = 1000;

/// One review of a received order. The server does not say who wrote it.
class ShopReview {
  const ShopReview({
    required this.reviewId,
    required this.rating,
    required this.createdAt,
    this.text,
    this.replyText,
    this.hidden = false,
  });

  factory ShopReview.fromJson(Map<String, dynamic> json) => ShopReview(
        reviewId: json['review_id'] as String,
        rating: (json['rating'] as num).toInt(),
        createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
        text: json['text'] as String?,
        replyText: json['reply_text'] as String?,
        hidden: json['status'] == 'hidden',
      );

  final String reviewId;

  /// 1 to 5.
  final int rating;
  final DateTime createdAt;
  final String? text;

  /// The shop's answer.
  final String? replyText;

  /// Taken off the shop page by a moderator; only the shop still sees it.
  final bool hidden;
}

/// Published reviews in numbers.
class ReviewSummary {
  const ReviewSummary({this.count = 0, this.average});

  factory ReviewSummary.fromJson(Map<String, dynamic> json) => ReviewSummary(
        count: (json['count'] as num).toInt(),
        average: (json['average'] as num?)?.toDouble(),
      );

  final int count;

  /// Null without reviews.
  final double? average;
}

class ReviewPage {
  const ReviewPage({required this.summary, required this.reviews});

  factory ReviewPage.fromJson(Map<String, dynamic> json) => ReviewPage(
        summary: ReviewSummary.fromJson(json['summary'] as Map<String, dynamic>),
        reviews: [
          for (final item in json['reviews'] as List)
            ShopReview.fromJson(item as Map<String, dynamic>),
        ],
      );

  final ReviewSummary summary;
  final List<ShopReview> reviews;
}

enum ReportTarget {
  review('review'),
  business('business');

  const ReportTarget(this.wireValue);

  final String wireValue;
}

enum ReportReason {
  spam('spam'),
  abuse('abuse'),
  falseInformation('false_information'),
  prohibitedGoods('prohibited_goods'),
  fraud('fraud'),
  personalData('personal_data'),
  other('other');

  const ReportReason(this.wireValue);

  final String wireValue;
}

class ReviewFailure implements Exception {
  const ReviewFailure(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'ReviewFailure($statusCode): $message';
}

abstract class ReviewRepository {
  /// Reviews anyone may read, newest first.
  Future<ReviewPage> shopReviews({
    required String businessStableId,
    required int limit,
    required int offset,
  });

  /// Reviews of a business the signed-in person works for, hidden ones too.
  Future<ReviewPage> businessReviews({
    required String accessToken,
    required String businessId,
    required int limit,
    required int offset,
  });

  /// Answers a review, or changes the answer.
  Future<ShopReview> reply({
    required String accessToken,
    required String businessId,
    required String reviewId,
    required String text,
  });

  Future<void> report({
    required String accessToken,
    required ReportTarget target,
    required String targetId,
    required ReportReason reason,
    String? text,
  });
}
