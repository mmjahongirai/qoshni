import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/reviews/application/review_list_controller.dart';
import 'package:qoshni/features/reviews/domain/shop_review.dart';
import 'package:qoshni/features/reviews/presentation/review_dialogs.dart';
import 'package:qoshni/features/reviews/presentation/review_list_view.dart';

/// Reviews of the linked business, and the shop's answers to them.
class BusinessReviewsPage extends StatefulWidget {
  const BusinessReviewsPage({super.key, this.branches, this.repository});

  /// Injected in tests.
  final BusinessLiveBranchesController? branches;
  final ReviewRepository? repository;

  @override
  State<BusinessReviewsPage> createState() => _BusinessReviewsPageState();
}

class _BusinessReviewsPageState extends State<BusinessReviewsPage> {
  late final BusinessLiveBranchesController _branches =
      widget.branches ?? getIt<BusinessLiveBranchesController>();
  late final ReviewRepository _repository =
      widget.repository ?? getIt<ReviewRepository>();

  /// Null until the business is known, and when there is none.
  ReviewListController? _reviews;
  String? _businessId;
  bool _opening = true;

  String? get _token => _branches.integration.accessTokenReader.accessToken;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _open());
  }

  @override
  void dispose() {
    _reviews?.dispose();
    super.dispose();
  }

  Future<void> _open() async {
    // Opened by its address, not from the Business Center.
    if (_branches.business == null) {
      await _branches.integration.refresh();
      await _branches.load();
    }
    if (!mounted) {
      return;
    }
    final businessId = _branches.business?.businessId;
    setState(() {
      _opening = false;
      _businessId = businessId;
      if (businessId != null) {
        _reviews = ReviewListController(
          (limit, offset) => _repository.businessReviews(
            accessToken: _token ?? '',
            businessId: businessId,
            limit: limit,
            offset: offset,
          ),
        )..load();
      }
    });
  }

  bool get _canReply {
    final business = _branches.business;
    return business != null && business.isActive && business.role.managesCatalog;
  }

  Future<void> _reply(ShopReview review) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final text = await askForReply(
      context,
      title: l10n.reviewReplyTitle,
      hint: l10n.reviewReplyHint,
      current: review.replyText,
    );
    if (text == null) {
      return;
    }
    try {
      final updated = await _repository.reply(
        accessToken: _token ?? '',
        businessId: _businessId!,
        reviewId: review.reviewId,
        text: text,
      );
      if (mounted) {
        _reviews?.replace(updated);
      }
    } on ReviewFailure {
      messenger.showSnackBar(SnackBar(content: Text(l10n.reviewReplyFailed)));
    }
  }

  Widget _body(AppLocalizations l10n) {
    if (_opening) {
      return const Center(child: CircularProgressIndicator());
    }
    final reviews = _reviews;
    if (reviews == null) {
      return Center(
        child: AppEmptyState(
          icon: Icons.rate_review_outlined,
          title: l10n.businessReviewListTitle,
          message: l10n.businessReviewsUnavailable,
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: reviews.load,
      child: ListView(
        padding: responsivePagePadding(context),
        children: [
          ReviewListView(
            controller: reviews,
            onReply: _canReply ? _reply : null,
            onReport: (review) => reportToModerators(
              context,
              repository: _repository,
              accessToken: _token,
              target: ReportTarget.review,
              targetId: review.reviewId,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(l10n.businessReviewListTitle),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: _body(l10n),
          ),
        ),
      ),
    );
  }
}
