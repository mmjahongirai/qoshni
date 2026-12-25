import 'package:flutter/material.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/reviews/application/review_list_controller.dart';
import 'package:qoshni/features/reviews/domain/shop_review.dart';
import 'package:qoshni/features/reviews/presentation/review_dialogs.dart';
import 'package:qoshni/features/reviews/presentation/review_list_view.dart';

/// What buyers said about a shop, for everyone who opens its page.
class ShopReviewsSection extends StatefulWidget {
  const ShopReviewsSection({
    required this.businessStableId,
    this.repository,
    this.accessToken,
    super.key,
  });

  /// The id the server knows the shop by.
  final String businessStableId;

  /// Injected in tests.
  final ReviewRepository? repository;
  final String? Function()? accessToken;

  @override
  State<ShopReviewsSection> createState() => _ShopReviewsSectionState();
}

class _ShopReviewsSectionState extends State<ShopReviewsSection> {
  late final ReviewRepository _repository =
      widget.repository ?? getIt<ReviewRepository>();
  late final _controller = ReviewListController(
    (limit, offset) => _repository.shopReviews(
      businessStableId: widget.businessStableId,
      limit: limit,
      offset: offset,
    ),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller.load());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _report(ReportTarget target, String targetId) {
    final token = widget.accessToken ?? () => getIt<AuthController>().accessToken;
    reportToModerators(
      context,
      repository: _repository,
      accessToken: token(),
      target: target,
      targetId: targetId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppSurfaceCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.reviewsTitle, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: AppSpacing.sm),
          ReviewListView(
            controller: _controller,
            onReport: (review) => _report(ReportTarget.review, review.reviewId),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () =>
                  _report(ReportTarget.business, widget.businessStableId),
              icon: const Icon(Icons.flag_outlined),
              label: Text(l10n.reportShop),
            ),
          ),
        ],
      ),
    );
  }
}
