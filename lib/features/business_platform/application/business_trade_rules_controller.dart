import 'package:flutter/foundation.dart';
import 'package:qoshni/features/business_platform/application/business_live_branches_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/trade_rules/trade_rules.dart';

/// Minimum order, delivery and discounts of the business loaded in [branches].
///
/// The owner and managers see them; operators do not.
class BusinessTradeRulesController extends ChangeNotifier {
  BusinessTradeRulesController({
    required this.branches,
    required this.repository,
    required this.loadItems,
  });

  final BusinessLiveBranchesController branches;
  final TradeRulesRepository repository;

  /// Items a discount can be limited to; null when they could not be read.
  final Future<List<AuthoritativeCatalogItem>?> Function() loadItems;

  bool loading = false;
  bool saving = false;
  bool loaded = false;
  int? minimumOrder;
  DeliverySettings delivery = const DeliverySettings();
  List<LiveDiscount> discounts = const [];
  AuthoritativeCatalogFailure? failure;

  bool get isAvailable => branches.business?.role.managesCatalog ?? false;

  bool get canEdit =>
      isAvailable && loaded && (branches.business?.isActive ?? false);

  String? get _token => branches.integration.accessTokenReader.accessToken;

  Future<void> load() async {
    final token = _token;
    final businessId = branches.business?.businessId;
    loaded = false;
    minimumOrder = null;
    delivery = const DeliverySettings();
    discounts = const [];
    failure = null;
    if (!isAvailable || token == null || businessId == null) {
      loading = false;
      notifyListeners();
      return;
    }
    loading = true;
    notifyListeners();
    try {
      final (minimum, delivers, listed) = await (
        repository.minimumOrder(accessToken: token, businessId: businessId),
        repository.deliverySettings(accessToken: token, businessId: businessId),
        repository.listDiscounts(accessToken: token, businessId: businessId),
      ).wait;
      if (branches.business?.businessId == businessId) {
        minimumOrder = minimum;
        delivery = delivers;
        discounts = listed;
        loaded = true;
      }
    } on ParallelWaitError {
      failure = const AuthoritativeCatalogFailure(
        code: AuthoritativeCatalogErrorCode.unknown,
        message: 'Trade rules were not loaded.',
      );
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> saveMinimumOrder(int? amountMinor) {
    return _write((token, businessId) async {
      final saved = await repository.saveMinimumOrder(
        accessToken: token,
        businessId: businessId,
        amountMinor: amountMinor,
      );
      return () => minimumOrder = saved;
    });
  }

  Future<bool> saveDelivery(DeliverySettings settings) {
    return _write((token, businessId) async {
      final saved = await repository.saveDeliverySettings(
        accessToken: token,
        businessId: businessId,
        settings: settings,
      );
      return () => delivery = saved;
    });
  }

  Future<bool> createDiscount(LiveDiscountDraft draft) {
    return _write((token, businessId) async {
      final created = await repository.createDiscount(
        accessToken: token,
        businessId: businessId,
        draft: draft,
      );
      return () => discounts = [created, ...discounts];
    });
  }

  Future<bool> endDiscount(String discountId) {
    return _write((token, businessId) async {
      final ended = await repository.endDiscount(
        accessToken: token,
        businessId: businessId,
        discountId: discountId,
      );
      return () => discounts = [
            for (final discount in discounts)
              if (discount.discountId == discountId) ended else discount,
          ];
    });
  }

  /// Runs one change; its result is kept only if the business is still open.
  Future<bool> _write(
    Future<void Function()> Function(String token, String businessId) action,
  ) async {
    final token = _token;
    final businessId = branches.business?.businessId;
    if (saving || !canEdit || token == null || businessId == null) {
      return false;
    }
    saving = true;
    failure = null;
    notifyListeners();
    try {
      final apply = await action(token, businessId);
      if (branches.business?.businessId == businessId) {
        apply();
      }
      return true;
    } on AuthoritativeCatalogFailure catch (error) {
      failure = error;
      return false;
    } finally {
      saving = false;
      notifyListeners();
    }
  }
}
