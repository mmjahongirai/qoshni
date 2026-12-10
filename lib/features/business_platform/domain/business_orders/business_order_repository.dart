import 'package:qoshni/features/business_platform/domain/business_orders/business_order.dart';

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
}
