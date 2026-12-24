import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/features/business_platform/application/business_order_inbox_controller.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/location/domain/address_parts.dart';
import 'package:qoshni/features/location/presentation/address_text.dart';
import 'package:qoshni/features/location/presentation/map_point_field.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';
import 'package:qoshni/features/orders/domain/order_payment.dart';

/// Server orders for the linked business: accept or reject, then mark an
/// accepted order ready, on its way, paid in cash and handed over.
///
/// Hidden until a verified business is linked. Reloads when the owner picks
/// another business.
class BusinessOrderInboxSection extends StatefulWidget {
  const BusinessOrderInboxSection({super.key, this.inbox});

  final BusinessOrderInboxController? inbox;

  @override
  State<BusinessOrderInboxSection> createState() =>
      _BusinessOrderInboxSectionState();
}

class _BusinessOrderInboxSectionState extends State<BusinessOrderInboxSection> {
  late final BusinessOrderInboxController _inbox;
  String? _watchedApplicationId;

  @override
  void initState() {
    super.initState();
    _inbox = widget.inbox ?? getIt<BusinessOrderInboxController>();
    _inbox.integration.addListener(_onLinkChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onLinkChanged());
  }

  @override
  void dispose() {
    _inbox.integration.removeListener(_onLinkChanged);
    super.dispose();
  }

  void _onLinkChanged() {
    final id = _inbox.isReady ? _inbox.integration.applicationId : null;
    if (id == _watchedApplicationId) {
      return;
    }
    _watchedApplicationId = id;
    _inbox.load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return ListenableBuilder(
      listenable: _inbox,
      builder: (context, _) {
        if (!_inbox.isReady) {
          return const SizedBox.shrink();
        }
        return AppSurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.receipt_long_outlined, color: colorScheme.primary),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      _inbox.waitingCount > 0
                          ? '${l10n.businessOrdersTitle} (${_inbox.waitingCount})'
                          : l10n.businessOrdersTitle,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('business-orders-refresh'),
                    tooltip: l10n.businessOrdersRefresh,
                    onPressed: _inbox.loading ? null : _inbox.load,
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
              Text(
                l10n.businessOrdersExpiryHint,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              if (_inbox.failure != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Text(
                    _inbox.orders.isEmpty
                        ? l10n.businessOrdersLoadFailed
                        : l10n.businessOrdersDecisionFailed,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.error,
                    ),
                  ),
                ),
              if (_inbox.loading && _inbox.orders.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (_inbox.orders.isEmpty && _inbox.failure == null)
                Text(l10n.businessOrdersEmpty, style: textTheme.bodyMedium)
              else
                for (final order in _inbox.orders)
                  _OrderTile(
                    order: order,
                    busy: _inbox.busy.contains(order.orderId),
                    onAccept: () => _inbox.accept(order.orderId),
                    onReject: () => _inbox.reject(order.orderId),
                    onReady: () => _inbox.markReady(order.orderId),
                    onSendOut: () => _inbox.markOutForDelivery(order.orderId),
                    onHandOver: () => _inbox.markHandedOver(order.orderId),
                    onCash: () => _inbox.collectCash(order.orderId),
                  ),
            ],
          ),
        );
      },
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({
    required this.order,
    required this.busy,
    required this.onAccept,
    required this.onReject,
    required this.onReady,
    required this.onSendOut,
    required this.onHandOver,
    required this.onCash,
  });

  final BusinessOrder order;
  final bool busy;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final VoidCallback onReady;
  final VoidCallback onSendOut;
  final VoidCallback onHandOver;
  final VoidCallback onCash;

  String _status(AppLocalizations l10n) => switch (order.status) {
        BusinessOrderStatus.accepted
            when order.fulfillment == OrderFulfillment.ready =>
          order.type.needsAddress
              ? l10n.businessOrdersStatusPacked
              : l10n.businessOrdersStatusReady,
        BusinessOrderStatus.accepted
            when order.fulfillment == OrderFulfillment.outForDelivery =>
          l10n.businessOrdersStatusOut,
        BusinessOrderStatus.accepted
            when order.fulfillment == OrderFulfillment.fulfilled =>
          l10n.businessOrdersStatusFulfilled,
        BusinessOrderStatus.pendingAcceptance =>
          l10n.businessOrdersStatusPending,
        BusinessOrderStatus.accepted => l10n.businessOrdersStatusAccepted,
        BusinessOrderStatus.rejected => l10n.businessOrdersStatusRejected,
        BusinessOrderStatus.cancelled => l10n.businessOrdersStatusCancelled,
        BusinessOrderStatus.expired => l10n.businessOrdersStatusExpired,
        BusinessOrderStatus.unknown => l10n.businessOrdersStatusUnknown,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final amount =
        NumberFormat.decimalPattern(l10n.localeName).format(order.totalMinor);
    final time = DateFormat.MMMd(l10n.localeName).add_Hm().format(order.createdAt);

    return Container(
      key: ValueKey('business-order-${order.orderId}'),
      margin: const EdgeInsets.only(top: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _status(l10n),
                  style: textTheme.labelLarge?.copyWith(
                    color: order.status.awaitsDecision
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(time, style: textTheme.bodySmall),
            ],
          ),
          if (order.branchName case final branch?)
            Text(branch, style: textTheme.bodySmall),
          Text(
            switch (order.type) {
              QoshniCheckoutFulfillmentType.pickup =>
                l10n.checkoutFulfillmentPickup,
              QoshniCheckoutFulfillmentType.delivery =>
                l10n.checkoutFulfillmentDelivery,
              QoshniCheckoutFulfillmentType.serviceAtLocation =>
                l10n.checkoutFulfillmentServiceAtLocation,
            },
            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          if (order.deliveryAddress case final address?)
            _DeliveryAddress(
              address: address,
              distanceM: order.deliveryDistanceM,
            ),
          const SizedBox(height: 4),
          for (final line in order.lines)
            Text(
              l10n.businessOrdersLine(line.title, line.quantity),
              style: textTheme.bodyMedium,
            ),
          if (order.discountMinor > 0)
            Text(
              l10n.orderDiscountLine(
                NumberFormat.decimalPattern(l10n.localeName)
                    .format(order.discountMinor),
              ),
              style: textTheme.bodySmall,
            ),
          if (order.deliveryFeeMinor > 0)
            Text(
              l10n.orderDeliveryLine(
                NumberFormat.decimalPattern(l10n.localeName)
                    .format(order.deliveryFeeMinor),
              ),
              style: textTheme.bodySmall,
            ),
          const SizedBox(height: 4),
          Text(
            l10n.businessOrdersTotal(amount),
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          if (switch (order.payment) {
            OrderPayment.pending => l10n.myOrdersPaymentPending,
            OrderPayment.paid => l10n.businessOrdersPaid,
            OrderPayment.refunded => l10n.myOrdersRefunded,
            OrderPayment.unpaid || OrderPayment.unknown => null,
          }
              case final payment?)
            Text(payment, style: textTheme.bodySmall)
          else if (order.canTakeCash)
            TextButton.icon(
              key: ValueKey('business-order-cash-${order.orderId}'),
              onPressed: busy ? null : onCash,
              icon: const Icon(Icons.payments_outlined),
              label: Text(l10n.businessOrdersTakeCash),
            ),
          if (order.status.awaitsDecision) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    key: ValueKey('business-order-accept-${order.orderId}'),
                    onPressed: busy ? null : onAccept,
                    child: Text(l10n.businessOrdersAccept),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: OutlinedButton(
                    key: ValueKey('business-order-reject-${order.orderId}'),
                    onPressed: busy ? null : onReject,
                    child: Text(l10n.businessOrdersReject),
                  ),
                ),
              ],
            ),
          ],
          if (order.canHandOver) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                if (order.canMarkReady) ...[
                  Expanded(
                    child: OutlinedButton(
                      key: ValueKey('business-order-ready-${order.orderId}'),
                      onPressed: busy ? null : onReady,
                      child: Text(l10n.businessOrdersMarkReady),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
                if (order.canSendOut) ...[
                  Expanded(
                    child: OutlinedButton(
                      key: ValueKey('business-order-out-${order.orderId}'),
                      onPressed: busy ? null : onSendOut,
                      child: Text(l10n.businessOrdersMarkOut),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                ],
                Expanded(
                  child: FilledButton(
                    key: ValueKey('business-order-handover-${order.orderId}'),
                    onPressed: busy ? null : onHandOver,
                    child: Text(l10n.businessOrdersMarkHandedOver),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _DeliveryAddress extends StatelessWidget {
  const _DeliveryAddress({required this.address, required this.distanceM});

  final OrderDeliveryAddress address;
  final int? distanceM;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final distance = distanceM;
    // Selectable, so the phone and the map point can be copied.
    return SelectableText(
      [
        ?addressText(l10n, address.parts, description: address.description),
        if (address.parts[AddressPart.contactPhone] case final phone?)
          l10n.businessOrdersPhone(phone),
        l10n.businessOrdersPoint(
          formatMapPoint(address.latitude, address.longitude),
        ),
        if (distance != null)
          l10n.businessOrdersDistance(
            NumberFormat('0.0', l10n.localeName).format(distance / 1000),
          ),
      ].join('\n'),
      style: Theme.of(context).textTheme.bodySmall,
    );
  }
}
