import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/platform/open_link.dart' as platform;
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/app_message_banner.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';
import 'package:qoshni/features/home/presentation/orders/demo_order_date_format.dart';
import 'package:qoshni/features/orders/application/buyer_order_controller.dart';
import 'package:qoshni/features/orders/domain/buyer_order.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/location/presentation/address_text.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';
import 'package:qoshni/features/orders/domain/order_payment.dart';
import 'package:qoshni/features/reviews/presentation/review_dialogs.dart';
import 'package:qoshni/features/support/ask_support.dart';
import 'package:qoshni/features/support/support_ticket.dart';
import 'package:qoshni/routing/route_paths.dart';

/// "My orders": the buyer's real orders from the server, newest first.
class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({
    super.key,
    this.controller,
    this.openLink = platform.openLink,
  });

  /// Injected in tests; defaults to the app-wide controller.
  final BuyerOrderController? controller;

  /// Opens the payment page; false when this device cannot.
  final bool Function(Uri link) openLink;

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage> {
  late final BuyerOrderController _controller =
      widget.controller ?? getIt<BuyerOrderController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _controller.load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(l10n.myOrdersTitle),
        actions: [
          IconButton(
            tooltip: l10n.myOrdersRefresh,
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _controller.load,
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => ResponsiveLayout(
            phone: _Body(
              maxWidth: 520,
              controller: _controller,
              openLink: widget.openLink,
            ),
            tablet: _Body(
              maxWidth: 760,
              controller: _controller,
              openLink: widget.openLink,
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.maxWidth,
    required this.controller,
    required this.openLink,
  });

  final double maxWidth;
  final BuyerOrderController controller;
  final bool Function(Uri link) openLink;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (!controller.isSignedIn) {
      return Center(
        child: AppEmptyState(
          icon: Icons.lock_outline_rounded,
          title: l10n.myOrdersTitle,
          message: l10n.myOrdersSignInRequired,
          action: FilledButton(
            onPressed: () => context.pushNamed(RouteNames.authSignIn),
            child: Text(l10n.myOrdersSignIn),
          ),
        ),
      );
    }
    if (controller.loading && controller.orders.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.failed && controller.orders.isEmpty) {
      return Center(
        child: AppEmptyState(
          icon: Icons.cloud_off_rounded,
          title: l10n.myOrdersTitle,
          message: l10n.myOrdersLoadFailed,
          action: FilledButton(
            onPressed: controller.load,
            child: Text(l10n.myOrdersRefresh),
          ),
        ),
      );
    }
    if (controller.orders.isEmpty) {
      return Center(
        child: AppEmptyState(
          icon: Icons.receipt_long_outlined,
          title: l10n.myOrdersEmptyTitle,
          message: l10n.myOrdersEmptyBody,
          action: FilledButton(
            onPressed: () => context.go(RoutePaths.home),
            child: Text(l10n.cartBrowseHome),
          ),
        ),
      );
    }

    final orders = controller.orders;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: RefreshIndicator(
          onRefresh: controller.load,
          child: ListView(
            padding: responsivePagePadding(context),
            children: [
              if (controller.cancelFailed) ...[
                AppMessageBanner(
                  icon: Icons.error_outline_rounded,
                  tone: AppMessageTone.error,
                  message: l10n.myOrdersCancelFailed,
                ),
                const SizedBox(height: 10),
              ],
              if (controller.payFailed) ...[
                AppMessageBanner(
                  icon: Icons.error_outline_rounded,
                  tone: AppMessageTone.error,
                  message: l10n.myOrdersPayFailed,
                ),
                const SizedBox(height: 10),
              ],
              if (controller.reviewFailed) ...[
                AppMessageBanner(
                  icon: Icons.error_outline_rounded,
                  tone: AppMessageTone.error,
                  message: l10n.myOrdersReviewFailed,
                ),
                const SizedBox(height: 10),
              ],
              if (controller.failed) ...[
                AppMessageBanner(
                  icon: Icons.cloud_off_rounded,
                  tone: AppMessageTone.error,
                  message: l10n.myOrdersLoadFailed,
                ),
                const SizedBox(height: 10),
              ],
              for (final order in orders) ...[
                _OrderCard(
                  order: order,
                  busy: controller.busy.contains(order.orderId),
                  onCancel: () => _confirmCancel(context, order),
                  onPay: (provider) => _pay(context, order, provider),
                  onReview: () => _review(context, order),
                  onProblem: () => askSupport(
                    context,
                    repository: getIt<SupportRepository>(),
                    orderId: order.orderId,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pay(
    BuildContext context,
    BuyerOrder order,
    OnlinePaymentProvider provider,
  ) async {
    final link = await controller.paymentLink(order.orderId, provider);
    if (link == null || openLink(link) || !context.mounted) {
      return;
    }
    await Clipboard.setData(ClipboardData(text: link.toString()));
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).myOrdersPayLinkCopied),
        ),
      );
    }
  }

  Future<void> _review(BuildContext context, BuyerOrder order) async {
    final answer = await askForReview(context);
    if (answer != null) {
      await controller.review(
        order.orderId,
        rating: answer.rating,
        text: answer.text,
      );
    }
  }

  Future<void> _confirmCancel(BuildContext context, BuyerOrder order) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.myOrdersCancelConfirmTitle),
        content: Text(l10n.myOrdersCancelConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.myOrdersCancelKeep),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.myOrdersCancel),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await controller.cancel(order.orderId);
    }
  }
}

/// Status shown on an order card. An accepted order shows how far the shop
/// got with it once that is past "accepted".
String myOrderDisplayLabel(AppLocalizations l10n, BuyerOrder order) {
  if (order.status == BuyerOrderStatus.accepted) {
    switch (order.fulfillment) {
      case OrderFulfillment.ready:
        return order.type.needsAddress
            ? l10n.myOrdersStatusPacked
            : l10n.myOrdersStatusReady;
      case OrderFulfillment.outForDelivery:
        return l10n.myOrdersStatusOut;
      case OrderFulfillment.fulfilled:
        return l10n.myOrdersStatusFulfilled;
      case OrderFulfillment.notStarted ||
            OrderFulfillment.inProgress ||
            OrderFulfillment.unknown:
        break;
    }
  }
  return myOrderStatusLabel(l10n, order.status);
}

String myOrderStatusLabel(AppLocalizations l10n, BuyerOrderStatus status) {
  return switch (status) {
    BuyerOrderStatus.pendingAcceptance => l10n.myOrdersStatusPending,
    BuyerOrderStatus.accepted => l10n.myOrdersStatusAccepted,
    BuyerOrderStatus.rejected => l10n.myOrdersStatusRejected,
    BuyerOrderStatus.cancelled => l10n.myOrdersStatusCancelled,
    BuyerOrderStatus.expired => l10n.myOrdersStatusExpired,
    BuyerOrderStatus.unknown => l10n.myOrdersStatusUnknown,
  };
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    required this.order,
    required this.busy,
    required this.onCancel,
    required this.onPay,
    required this.onReview,
    required this.onProblem,
  });

  final BuyerOrder order;
  final bool busy;
  final VoidCallback onCancel;
  final void Function(OnlinePaymentProvider provider) onPay;
  final VoidCallback onReview;
  final VoidCallback onProblem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final (chipBackground, chipForeground) = switch (order.status) {
      BuyerOrderStatus.pendingAcceptance => (
          scheme.tertiaryContainer,
          scheme.onTertiaryContainer,
        ),
      BuyerOrderStatus.accepted => (
          scheme.primaryContainer,
          scheme.onPrimaryContainer,
        ),
      BuyerOrderStatus.rejected || BuyerOrderStatus.expired => (
          scheme.errorContainer,
          scheme.onErrorContainer,
        ),
      _ => (scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
    };

    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            order.businessName ?? l10n.myOrdersStoreFallback,
            style: textTheme.titleMedium,
          ),
          if (order.branchName case final branch?) ...[
            const SizedBox(height: AppSpacing.xxs),
            Text(
              [branch, order.branchAddress].whereType<String>().join(' · '),
              style: textTheme.bodyMedium,
            ),
          ],
          if (order.deliveryAddress case final address?) ...[
            const SizedBox(height: AppSpacing.xxs),
            Text(
              [
                l10n.checkoutFulfillmentDelivery,
                ?addressText(
                  l10n,
                  address.parts,
                  description: address.description,
                ),
              ].join(': '),
              style: textTheme.bodyMedium,
            ),
          ],
          const SizedBox(height: AppSpacing.xxs),
          Text(
            '${l10n.myOrdersReference(order.shortReference)} · '
            '${formatDemoOrderDateTime(context, order.createdAt)}',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final line in order.lines)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.businessOrdersLine(line.title, line.quantity),
                      style: textTheme.bodyMedium,
                    ),
                  ),
                  Text(
                    formatCartDemoMoney(l10n, line.lineSubtotalMinor),
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          if (order.discountMinor > 0)
            Text(
              l10n.orderDiscountLine(
                formatUzsGrouped(order.discountMinor, l10n.localeName),
              ),
              style: textTheme.bodyMedium,
            ),
          if (order.deliveryFeeMinor > 0)
            Text(
              l10n.orderDeliveryLine(
                formatUzsGrouped(order.deliveryFeeMinor, l10n.localeName),
              ),
              style: textTheme.bodyMedium,
            ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${l10n.myOrdersUnits(order.totalUnits)} · '
            '${l10n.businessOrdersTotal(formatUzsGrouped(order.totalMinor, l10n.localeName))}',
            style: textTheme.titleSmall,
          ),
          if (switch (order.payment) {
            OrderPayment.pending => l10n.myOrdersPaymentPending,
            OrderPayment.paid => l10n.myOrdersPaid,
            OrderPayment.refunded => l10n.myOrdersRefunded,
            OrderPayment.unpaid || OrderPayment.unknown => null,
          }
              case final payment?)
            Text(payment, style: textTheme.bodyMedium),
          if (order.myRating case final rating?)
            Text(l10n.myOrdersMyRating(rating), style: textTheme.bodyMedium),
          if (order.canReview) ...[
            const SizedBox(height: AppSpacing.sm),
            FilledButton.tonalIcon(
              onPressed: busy ? null : onReview,
              icon: const Icon(Icons.star_outline_rounded),
              label: Text(l10n.myOrdersReview),
            ),
          ],
          if (order.onlineProviders.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.xs,
              children: [
                for (final provider in order.onlineProviders)
                  FilledButton.tonalIcon(
                    onPressed: busy ? null : () => onPay(provider),
                    icon: const Icon(Icons.credit_card_rounded),
                    label: Text(l10n.myOrdersPayWith(provider.label)),
                  ),
              ],
            ),
          ],
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: AppSpacing.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: chipBackground,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    myOrderDisplayLabel(l10n, order),
                    style: textTheme.labelMedium?.copyWith(color: chipForeground),
                  ),
                ),
              ),
              const Spacer(),
              if (order.status.canCancel)
                busy
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : TextButton(
                        onPressed: onCancel,
                        child: Text(l10n.myOrdersCancel),
                      ),
            ],
          ),
          TextButton.icon(
            onPressed: onProblem,
            icon: const Icon(Icons.support_agent_rounded),
            label: Text(l10n.myOrdersProblem),
          ),
        ],
      ),
    );
  }
}
