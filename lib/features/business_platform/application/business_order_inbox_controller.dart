import 'package:flutter/foundation.dart';
import 'package:qoshni/features/business_platform/application/business_catalog_integration_controller.dart';
import 'package:qoshni/features/business_platform/domain/authoritative_catalog/authoritative_catalog.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order.dart';
import 'package:qoshni/features/business_platform/domain/business_orders/business_order_repository.dart';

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

  /// Order ids with an accept or reject request in flight.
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

  Future<bool> accept(String orderId) => _decide(orderId, accept: true);

  Future<bool> reject(String orderId) => _decide(orderId, accept: false);

  Future<bool> _decide(String orderId, {required bool accept}) async {
    final token = integration.accessTokenReader.accessToken;
    final applicationId = loadedApplicationId;
    if (token == null || applicationId == null || busy.contains(orderId)) {
      return false;
    }
    busy.add(orderId);
    failure = null;
    notifyListeners();
    try {
      final updated = accept
          ? await repository.acceptOrder(
              accessToken: token,
              applicationId: applicationId,
              orderId: orderId,
            )
          : await repository.rejectOrder(
              accessToken: token,
              applicationId: applicationId,
              orderId: orderId,
            );
      orders = [
        for (final order in orders)
          if (order.orderId == orderId)
            BusinessOrder(
              orderId: order.orderId,
              status: updated.status,
              totalMinor: updated.totalMinor,
              currencyCode: updated.currencyCode,
              createdAt: order.createdAt,
              lines: updated.lines.isEmpty ? order.lines : updated.lines,
            )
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
