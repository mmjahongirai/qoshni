import 'package:qoshni/features/business_platform/domain/business_orders/business_order.dart';
import 'package:qoshni/features/orders/domain/order_fulfillment.dart';

/// Owner order inbox on the server. Failures are thrown as
/// `AuthoritativeCatalogFailure`, like the owner catalog.
abstract class BusinessOrderRepository {
  Future<List<BusinessOrder>> listOrders({
    required String accessToken,
    required String applicationId,
  });

  Future<BusinessOrder> acceptOrder({
    required String accessToken,
    required String applicationId,
    required String orderId,
  });

  Future<BusinessOrder> rejectOrder({
    required String accessToken,
    required String applicationId,
    required String orderId,
  });

  /// Move an accepted order to [step] (`ready`, `out_for_delivery` or
  /// `fulfilled`).
  Future<BusinessOrder> updateFulfillment({
    required String accessToken,
    required String applicationId,
    required String orderId,
    required OrderFulfillment step,
  });

  /// Record that the shop got the buyer's cash.
  Future<BusinessOrder> collectCash({
    required String accessToken,
    required String applicationId,
    required String orderId,
  });
}
