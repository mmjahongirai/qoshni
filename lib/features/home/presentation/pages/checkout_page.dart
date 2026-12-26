import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:qoshni/core/localization/generated/app_localizations.dart';
import 'package:qoshni/core/responsive/responsive_layout.dart';
import 'package:qoshni/di/injection.dart';
import 'package:qoshni/core/widgets/app_price_text.dart';
import 'package:qoshni/features/auth/presentation/auth_controller.dart';
import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/home/presentation/widgets/cart_line_tile.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_branch_controller.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_controller.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_price_controller.dart';
import 'package:qoshni/features/checkout/application/qoshni_checkout_quote_service.dart';
import 'package:qoshni/features/checkout/application/qoshni_order_placement_service.dart';
import 'package:qoshni/features/checkout/domain/qoshni_delivery_target.dart';
import 'package:qoshni/features/location/application/qoshni_saved_places_controller.dart';
import 'package:qoshni/features/checkout/domain/qoshni_order_placement_result.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_session.dart';
import 'package:qoshni/features/home/presentation/cart/cart_currency_format.dart';
import 'package:qoshni/core/theme/app_tokens.dart';
import 'package:qoshni/core/widgets/app_empty_state.dart';
import 'package:qoshni/core/widgets/app_surface_card.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_address_section.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_branch_section.dart';
import 'package:qoshni/features/home/presentation/widgets/checkout_price_summary.dart';
import 'package:qoshni/routing/route_paths.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  bool _serverPlacementBusy = false;

  @override
  void initState() {
    super.initState();
    _places.addListener(_onTargetChanged);
    getIt<QoshniCheckoutBranchController>().addListener(_onTargetChanged);
    _auth.addListener(_onSignInChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _prepareCheckout();
      _places.refresh();
    });
  }

  @override
  void dispose() {
    _places.removeListener(_onTargetChanged);
    getIt<QoshniCheckoutBranchController>().removeListener(_onTargetChanged);
    _auth.removeListener(_onSignInChanged);
    super.dispose();
  }

  QoshniSavedPlacesController get _places => getIt<QoshniSavedPlacesController>();

  /// The chosen branch, and the chosen address unless the buyer comes.
  QoshniDeliveryTarget get _target => QoshniDeliveryTarget(
        savedPlaceId: getIt<QoshniCheckoutController>().fulfillment.needsAddress &&
                _places.canUseRemote
            ? _places.selected?.id
            : null,
        branchId: getIt<QoshniCheckoutBranchController>().selected?.branchId,
      );

  final _auth = getIt<AuthController>();
  late bool _signedIn = _auth.isSignedIn;

  /// The server prices a cart only for a signed-in buyer.
  void _onSignInChanged() {
    if (!mounted || _auth.isSignedIn == _signedIn) {
      return;
    }
    setState(() => _signedIn = _auth.isSignedIn);
    _places.refresh();
    _prepareCheckout();
  }

  Object? _pricedFor;

  Object get _targetKey => (
        _target.savedPlaceId,
        _target.branchId,
        _target.savedPlaceId == null ? null : _places.selected?.coordinates,
      );

  /// The delivery fee depends on the address and the branch.
  void _onTargetChanged() {
    final checkout = getIt<QoshniCheckoutController>();
    final session = checkout.session;
    if (!mounted ||
        session == null ||
        !checkout.fulfillment.needsAddress ||
        _pricedFor == _targetKey) {
      return;
    }
    _loadServerPrice(session);
  }

  void _prepareCheckout() {
    if (!mounted) {
      return;
    }
    final session = getIt<QoshniCheckoutController>().preparePricing();
    getIt<QoshniCheckoutBranchController>().load([
      for (final line in session.quote?.lines ?? const [])
        line.businessStableId,
    ]);
    _loadServerPrice(session);
  }

  void _loadServerPrice(QoshniCheckoutSession session) {
    _pricedFor = _targetKey;
    getIt<QoshniCheckoutPriceController>()
        .load(session.quote?.lines ?? const [], session.fulfillmentType, _target);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cartService = getIt<QoshniCartService>();
    final checkoutController = getIt<QoshniCheckoutController>();
    final branchController = getIt<QoshniCheckoutBranchController>();
    final priceController = getIt<QoshniCheckoutPriceController>();

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => context.pop()),
        title: Text(l10n.checkoutTitle),
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: Listenable.merge([
            cartService,
            checkoutController,
            branchController,
            priceController,
            _places,
          ]),
          builder: (context, _) {
            return ResponsiveLayout(
              phone: _CheckoutBody(
                maxWidth: 520,
                l10n: l10n,
                cartService: cartService,
                checkoutController: checkoutController,
                branchController: branchController,
                priceController: priceController,
                signedIn: _signedIn,
                onPrepare: _prepareCheckout,
                onTryServerPlacement: () =>
                    _tryServerPlacement(context, l10n, cartService, checkoutController),
                serverPlacementBusy: _serverPlacementBusy,
              ),
              tablet: _CheckoutBody(
                maxWidth: 760,
                l10n: l10n,
                cartService: cartService,
                checkoutController: checkoutController,
                branchController: branchController,
                priceController: priceController,
                signedIn: _signedIn,
                onPrepare: _prepareCheckout,
                onTryServerPlacement: () =>
                    _tryServerPlacement(context, l10n, cartService, checkoutController),
                serverPlacementBusy: _serverPlacementBusy,
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _tryServerPlacement(
    BuildContext context,
    AppLocalizations l10n,
    QoshniCartService cartService,
    QoshniCheckoutController checkoutController,
  ) async {
    if (_serverPlacementBusy) {
      return;
    }
    final session = checkoutController.session;
    final quote = session?.quote;
    if (session == null ||
        quote == null ||
        session.status != QoshniCheckoutSessionStatus.priced) {
      _prepareCheckout();
      return;
    }
    final branchController = getIt<QoshniCheckoutBranchController>();
    // One target for the quote and the order, whatever is tapped meanwhile.
    final target = _target;
    setState(() => _serverPlacementBusy = true);
    final quoteService = getIt<QoshniCheckoutQuoteService>();
    final issueResult = await quoteService.tryIssueServerQuote(
      checkoutController: checkoutController,
      session: session,
      pricedCart: quote,
      target: target,
    );
    if (!context.mounted) {
      return;
    }
    if (issueResult.outcome != QoshniServerQuoteIssueOutcome.success ||
        issueResult.serverQuote == null) {
      setState(() => _serverPlacementBusy = false);
      final message = switch (issueResult.outcome) {
        QoshniServerQuoteIssueOutcome.unavailableBackend =>
          l10n.checkoutServerOrderNotConfigured,
        QoshniServerQuoteIssueOutcome.unauthenticated =>
          l10n.checkoutServerOrderSignInRequired,
        QoshniServerQuoteIssueOutcome.catalogUnavailable =>
          l10n.checkoutServerOrderCatalogUnavailable,
        QoshniServerQuoteIssueOutcome.belowMinimumOrder =>
          l10n.checkoutBelowMinimumShort,
        QoshniServerQuoteIssueOutcome.deliveryProblem =>
          checkoutDeliveryProblemLabel(l10n, issueResult.deliveryProblem!),
        _ => l10n.checkoutPricingErrorBody,
      };
      if (issueResult.outcome ==
              QoshniServerQuoteIssueOutcome.belowMinimumOrder ||
          issueResult.outcome ==
              QoshniServerQuoteIssueOutcome.deliveryProblem) {
        _loadServerPrice(session);
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
      return;
    }
    final placement = getIt<QoshniOrderPlacementService>();
    final serverQuote = issueResult.serverQuote!;
    final quotedPrice = serverQuote.price;
    if (quotedPrice != null &&
        !getIt<QoshniCheckoutPriceController>().confirmSeen(quotedPrice)) {
      // Never order at a price the buyer has not seen.
      setState(() => _serverPlacementBusy = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.checkoutPriceChanged)),
      );
      return;
    }
    final idempotencyKey =
        'cli-${session.correlationReference}-${serverQuote.quoteId}-${serverQuote.pricingRevision}';
    final result = await placement.tryPlaceServerOrder(
      checkoutController: checkoutController,
      session: session,
      pricedCartSnapshot: quote,
      serverQuote: serverQuote,
      idempotencyKey: idempotencyKey,
      target: target,
    );
    if (!context.mounted) {
      return;
    }
    setState(() => _serverPlacementBusy = false);
    if (result.outcome == QoshniOrderPlacementOutcome.success) {
      // The server now holds the order; an emptied cart prevents a second one.
      cartService.clear();
      // A dialog, not a snackbar: the emptied cart replaces this page, so a
      // short-lived message would leave no sign that the order went through.
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          key: const ValueKey('checkout-server-order-placed'),
          icon: const Icon(Icons.check_circle_outline),
          title: Text(l10n.checkoutServerOrderPlaced),
          content: Text(
            l10n.checkoutServerOrderSuccess(result.serverOrderId ?? '—'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(MaterialLocalizations.of(dialogContext).okButtonLabel),
            ),
          ],
        ),
      );
      if (context.mounted) {
        context.pushReplacementNamed(RouteNames.myOrders);
      }
      return;
    }
    final message = switch (result.outcome) {
      QoshniOrderPlacementOutcome.unavailableBackend =>
        l10n.checkoutServerOrderNotConfigured,
      QoshniOrderPlacementOutcome.unauthenticated =>
        l10n.checkoutServerOrderSignInRequired,
      QoshniOrderPlacementOutcome.catalogUnavailable =>
        l10n.checkoutServerOrderCatalogUnavailable,
      QoshniOrderPlacementOutcome.branchRequired => l10n.checkoutBranchChoose,
      QoshniOrderPlacementOutcome.branchUnavailable =>
        l10n.checkoutBranchUnavailable,
      QoshniOrderPlacementOutcome.branchClosed => l10n.checkoutBranchClosed,
      QoshniOrderPlacementOutcome.belowMinimumOrder =>
        l10n.checkoutBelowMinimumShort,
      QoshniOrderPlacementOutcome.deliveryUnavailable =>
        l10n.checkoutDeliveryUnavailable,
      QoshniOrderPlacementOutcome.addressRequired =>
        l10n.checkoutAddressRequired,
      QoshniOrderPlacementOutcome.outOfDeliveryArea =>
        l10n.checkoutOutOfDeliveryArea,
      QoshniOrderPlacementOutcome.tooManyOpenOrders =>
        l10n.checkoutTooManyOpenOrders,
      QoshniOrderPlacementOutcome.staleQuote => l10n.checkoutPriceChanged,
      _ => l10n.checkoutPricingErrorBody,
    };
    if (result.outcome == QoshniOrderPlacementOutcome.branchRequired ||
        result.outcome == QoshniOrderPlacementOutcome.branchUnavailable ||
        result.outcome == QoshniOrderPlacementOutcome.branchClosed) {
      // Show the branches as they are now, not as they were on arrival.
      branchController.load([
        for (final line in quote.lines) line.businessStableId,
      ]);
    }
    if (result.outcome == QoshniOrderPlacementOutcome.belowMinimumOrder ||
        result.outcome == QoshniOrderPlacementOutcome.deliveryUnavailable ||
        result.outcome == QoshniOrderPlacementOutcome.staleQuote) {
      _loadServerPrice(session);
    }
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _CheckoutBody extends StatelessWidget {
  const _CheckoutBody({
    required this.maxWidth,
    required this.l10n,
    required this.cartService,
    required this.checkoutController,
    required this.branchController,
    required this.priceController,
    required this.signedIn,
    required this.onPrepare,
    required this.onTryServerPlacement,
    required this.serverPlacementBusy,
  });

  final double maxWidth;
  final AppLocalizations l10n;
  final QoshniCartService cartService;
  final QoshniCheckoutController checkoutController;
  final QoshniCheckoutBranchController branchController;
  final QoshniCheckoutPriceController priceController;
  final bool signedIn;
  final VoidCallback onPrepare;
  final VoidCallback onTryServerPlacement;
  final bool serverPlacementBusy;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final lines = cartService.cart.linesInOrder;

    if (lines.isEmpty) {
      return _CheckoutEmptyState(l10n: l10n);
    }

    final session = checkoutController.session;
    final textTheme = Theme.of(context).textTheme;

    return Align(
      alignment: Alignment.topCenter,
      // One scroll: a pinned total left no room for the address on a phone.
      child: ListView(
        children: [
          Padding(
            padding: responsivePagePadding(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _FulfillmentSelector(
                  l10n: l10n,
                  value: checkoutController.fulfillment,
                  onChanged: (value) {
                    checkoutController.setFulfillment(value);
                    onPrepare();
                  },
                ),
                if (checkoutController.fulfillment.needsAddress)
                  CheckoutAddressSection(
                    controller: getIt<QoshniSavedPlacesController>(),
                  ),
                CheckoutBranchSection(controller: branchController),
                if (session?.status == QoshniCheckoutSessionStatus.stale) ...[
                  const SizedBox(height: AppSpacing.sm),
                  _CheckoutBanner(
                    title: l10n.checkoutQuoteStaleTitle,
                    body: l10n.checkoutQuoteStaleBody,
                    onAction: onPrepare,
                    actionLabel: l10n.checkoutRecalculateAction,
                  ),
                ] else if (session?.status ==
                    QoshniCheckoutSessionStatus.invalid) ...[
                  const SizedBox(height: AppSpacing.sm),
                  _CheckoutBanner(
                    title: _invalidTitle(l10n, session!.validationMessage),
                    body: _invalidBody(l10n, session.validationMessage),
                    onAction: onPrepare,
                    actionLabel: l10n.checkoutRecalculateAction,
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                Text(
                  lines.first.product.businessTitle,
                  style: textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                for (final line in lines) ...[
                  CartLineTile(
                    line: line,
                    actions: Text(
                      l10n.checkoutQuantityLabel(line.quantity),
                      style: textTheme.bodySmall,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
          Container(
            alignment: Alignment.topCenter,
            padding: responsivePagePadding(context),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppSurfaceCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (priceController.price == null)
                          AppPriceText(
                            label: l10n.cartEstimatedTotalLabel(
                              formatSom(l10n, cartService.cart.totalSom),
                            ),
                            emphasis: PriceEmphasis.total,
                          ),
                        CheckoutPriceSummary(controller: priceController),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          l10n.checkoutPaymentCash,
                          style: textTheme.bodySmall,
                        ),
                        if (checkoutBranchBlocker(l10n, branchController)
                            case final blocker?) ...[
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            blocker,
                            key: const ValueKey('checkout-branch-blocker'),
                            style: textTheme.bodySmall?.copyWith(
                              color: colorScheme.error,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                        const SizedBox(height: AppSpacing.sm),
                        if (signedIn)
                          FilledButton(
                            key: const ValueKey('checkout-server-order-send'),
                            onPressed: serverPlacementBusy ||
                                    !branchController.canOrder ||
                                    !priceController.canOrder ||
                                    session?.status !=
                                        QoshniCheckoutSessionStatus.priced
                                ? null
                                : onTryServerPlacement,
                            child: serverPlacementBusy
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(l10n.checkoutServerOrderTryAction),
                          )
                        else ...[
                          Text(
                            l10n.checkoutServerOrderSignInRequired,
                            style: textTheme.bodyMedium,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          FilledButton(
                            key: const ValueKey('checkout-sign-in'),
                            onPressed: () =>
                                context.pushNamed(RouteNames.authSignIn),
                            child: Text(l10n.checkoutSignInAction),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _invalidTitle(AppLocalizations l10n, String? code) {
    if (code != null && code.contains('delivery')) {
      return l10n.checkoutUnsupportedFulfillmentTitle;
    }
    return l10n.checkoutPricingErrorTitle;
  }

  String _invalidBody(AppLocalizations l10n, String? code) {
    if (code != null && code.contains('delivery')) {
      return l10n.checkoutUnsupportedFulfillmentBody;
    }
    if (code == 'empty_cart') {
      return l10n.checkoutEmptyBody;
    }
    return l10n.checkoutPricingErrorBody;
  }
}

class _FulfillmentSelector extends StatelessWidget {
  const _FulfillmentSelector({
    required this.l10n,
    required this.value,
    required this.onChanged,
  });

  final AppLocalizations l10n;
  final QoshniCheckoutFulfillmentType value;
  final ValueChanged<QoshniCheckoutFulfillmentType> onChanged;

  @override
  Widget build(BuildContext context) {
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.checkoutFulfillmentLabel),
          const SizedBox(height: AppSpacing.xs),
          SegmentedButton<QoshniCheckoutFulfillmentType>(
            segments: [
              ButtonSegment(
                value: QoshniCheckoutFulfillmentType.pickup,
                label: Text(l10n.checkoutFulfillmentPickup),
              ),
              ButtonSegment(
                value: QoshniCheckoutFulfillmentType.delivery,
                label: Text(l10n.checkoutFulfillmentDelivery),
              ),
              ButtonSegment(
                value: QoshniCheckoutFulfillmentType.serviceAtLocation,
                label: Text(l10n.checkoutFulfillmentServiceAtLocation),
              ),
            ],
            selected: {value},
            onSelectionChanged: (set) => onChanged(set.first),
          ),
        ],
      ),
    );
  }
}

class _CheckoutBanner extends StatelessWidget {
  const _CheckoutBanner({
    required this.title,
    required this.body,
    required this.onAction,
    required this.actionLabel,
  });

  final String title;
  final String body;
  final VoidCallback onAction;
  final String actionLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AppSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            body,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    );
  }
}

class _CheckoutEmptyState extends StatelessWidget {
  const _CheckoutEmptyState({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AppEmptyState(
        icon: Icons.receipt_long_outlined,
        title: l10n.checkoutEmptyTitle,
        message: l10n.checkoutEmptyBody,
        action: FilledButton(
          onPressed: () => context.go(RoutePaths.home),
          child: Text(l10n.cartBrowseHome),
        ),
      ),
    );
  }
}
