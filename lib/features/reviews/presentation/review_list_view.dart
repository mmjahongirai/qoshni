import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/features/reviews/application/review_list_controller.dart';
import 'package:qoshni/features/reviews/domain/shop_review.dart';

/// Average, reviews and "show more". Not scrollable by itself.
class ReviewListView extends StatelessWidget {
  const ReviewListView({
    required this.controller,
    required this.onReport,
    this.onReply,
    super.key,
  });

  final ReviewListController controller;
  final void Function(ShopReview review) onReport;

  /// Null for people who cannot answer.
  final void Function(ShopReview review)? onReply;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: controller,
        builder: (context, _) => _content(context),
      );

  Widget _content(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final average = controller.summary.average;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (average != null) ...[
          Row(
            children: [
              const Icon(Icons.star_rounded, color: Colors.amber),
              const SizedBox(width: AppSpacing.xxs),
              Flexible(
                child: Text(
                  l10n.reviewSummary(
                    NumberFormat('0.0', l10n.localeName).format(average),
                    controller.summary.count,
                  ),
                  style: textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        if (controller.loaded && controller.reviews.isEmpty)
          Text(l10n.reviewsEmpty, style: textTheme.bodyMedium),
        for (final review in controller.reviews) ...[
          _ReviewTile(
            review: review,
            onReport: () => onReport(review),
            onReply: onReply == null ? null : () => onReply!(review),
          ),
          const Divider(),
        ],
        if (controller.loading)
          const Padding(
            padding: EdgeInsets.all(AppSpacing.sm),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (controller.failed) ...[
          Text(l10n.reviewsLoadFailed, style: textTheme.bodyMedium),
          TextButton(
            onPressed: controller.reviews.isEmpty
                ? controller.load
                : controller.loadMore,
            child: Text(l10n.reviewsRetry),
          ),
        ] else if (controller.hasMore)
          TextButton(
            onPressed: controller.loadMore,
            child: Text(l10n.reviewsShowMore),
          ),
      ],
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({
    required this.review,
    required this.onReport,
    required this.onReply,
  });

  final ShopReview review;
  final VoidCallback onReport;
  final VoidCallback? onReply;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Semantics(
              label: l10n.reviewStars(review.rating),
              child: ExcludeSemantics(
                child: Row(
                  children: [
                    for (var star = 1; star <= 5; star++)
                      Icon(
                        star <= review.rating
                            ? Icons.star_rounded
                            : Icons.star_outline_rounded,
                        size: 18,
                        color: Colors.amber,
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Text(
                DateFormat.yMMMd(l10n.localeName).format(review.createdAt),
                style: textTheme.bodySmall,
              ),
            ),
            if (!review.hidden)
              IconButton(
                tooltip: l10n.reviewReport,
                onPressed: onReport,
                icon: const Icon(Icons.flag_outlined, size: 20),
              ),
          ],
        ),
        if (review.hidden)
          Text(
            l10n.reviewHidden,
            style: textTheme.bodySmall?.copyWith(color: scheme.error),
          ),
        if (review.text case final text?)
          Text(text, style: textTheme.bodyMedium),
        if (review.replyText case final reply?)
          Padding(
            padding: const EdgeInsets.only(
              left: AppSpacing.md,
              top: AppSpacing.xs,
            ),
            child: Text(
              l10n.reviewShopReply(reply),
              style: textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ),
        if (onReply != null && !review.hidden)
          TextButton(
            onPressed: onReply,
            child: Text(
              review.replyText == null
                  ? l10n.reviewReply
                  : l10n.reviewReplyChange,
            ),
          ),
      ],
    );
  }
}
