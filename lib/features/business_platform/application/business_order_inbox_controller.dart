import 'package:flutter/foundation.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order_repository.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';

/// Owner inbox for the business linked in [integration].
///
/// Shows only what the server returned; after accept or reject the row is
/// replaced with the server's answer.
class BusinessOrderInboxController extends ChangeNotifier {
  BusinessOrderInboxController({
    required this.integration,
    required this.repository,
  });

  final BusinessCatalogIntegrationController integration;
  final BusinessOrderRepository repository;

  bool loading = false;
  List<BusinessOrder> orders = const [];
  AuthoritativeCatalogFailure? failure;

  /// Order ids with an accept, reject or fulfillment request in flight.
  final Set<String> busy = <String>{};

  /// Business the current [orders] belong to.
  String? loadedApplicationId;

  bool get isReady => integration.isLiveCatalogReady;

  int get waitingCount =>
      orders.where((order) => order.status.awaitsDecision).length;

  Future<void> load() async {
    final token = integration.accessTokenReader.accessToken;
    final applicationId = integration.applicationId;
    if (!isReady || token == null || applicationId == null) {
      orders = const [];
      loadedApplicationId = null;
      failure = null;
      notifyListeners();
      return;
    }
    loading = true;
    failure = null;
    notifyListeners();
    try {
      final listed = await repository.listOrders(
        accessToken: token,
        applicationId: applicationId,
      );
      if (integration.applicationId != applicationId) {
        return;
      }
      orders = listed;
      loadedApplicationId = applicationId;
    } on AuthoritativeCatalogFailure catch (error) {
      failure = error;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<bool> accept(String orderId) => _act(
        orderId,
        (token, applicationId) => repository.acceptOrder(
          accessToken: token,
          applicationId: applicationId,
          orderId: orderId,
        ),
      );

  Future<bool> reject(String orderId) => _act(
        orderId,
        (token, applicationId) => repository.rejectOrder(
          accessToken: token,
          applicationId: applicationId,
          orderId: orderId,
        ),
      );

  /// Tell the buyer the order is waiting for pickup.
  Future<bool> markReady(String orderId) =>
      _setFulfillment(orderId, OrderFulfillment.ready);

  /// Tell the buyer the order is on its way.
  Future<bool> markOutForDelivery(String orderId) =>
      _setFulfillment(orderId, OrderFulfillment.outForDelivery);

  Future<bool> collectCash(String orderId) => _act(
        orderId,
        (token, applicationId) => repository.collectCash(
          accessToken: token,
          applicationId: applicationId,
          orderId: orderId,
        ),
      );

  /// Record that the buyer received the order.
  Future<bool> markHandedOver(String orderId) =>
      _setFulfillment(orderId, OrderFulfillment.fulfilled);

  Future<bool> _setFulfillment(String orderId, OrderFulfillment step) => _act(
        orderId,
        (token, applicationId) => repository.updateFulfillment(
          accessToken: token,
          applicationId: applicationId,
          orderId: orderId,
          step: step,
        ),
      );

  Future<bool> _act(
    String orderId,
    Future<BusinessOrder> Function(String token, String applicationId) send,
  ) async {
    final token = integration.accessTokenReader.accessToken;
    final applicationId = loadedApplicationId;
    if (token == null || applicationId == null || busy.contains(orderId)) {
      return false;
    }
    busy.add(orderId);
    failure = null;
    notifyListeners();
    try {
      final updated = await send(token, applicationId);
      orders = [
        for (final order in orders)
          if (order.orderId == orderId)
            order.afterUpdate(updated)
          else
            order,
      ];
      return true;
    } on AuthoritativeCatalogFailure catch (error) {
      failure = error;
      if (error.code == AuthoritativeCatalogErrorCode.conflict) {
        busy.remove(orderId);
        await load();
      }
      return false;
    } finally {
      busy.remove(orderId);
      notifyListeners();
    }
  }
}
