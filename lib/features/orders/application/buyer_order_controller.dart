import 'package:flutter/foundation.dart';
import 'package:qoshni/features/orders/domain/buyer_order.dart';

/// The signed-in buyer's orders, exactly as the server returned them.
///
/// Without a session the list is empty; nothing is kept on the device.
class BuyerOrderController extends ChangeNotifier {
  BuyerOrderController({
    required this.repository,
    required this.accessToken,
  });

  final BuyerOrderRepository repository;

  /// Current access token, or null when signed out.
  final String? Function() accessToken;

  bool loading = false;
  bool failed = false;
  bool cancelFailed = false;
  List<BuyerOrder> orders = const [];

  /// Order ids with a cancel request in flight.
  final Set<String> busy = <String>{};

  bool get isSignedIn => (accessToken() ?? '').isNotEmpty;

  Future<void> load() async {
    final token = accessToken();
    if (token == null || token.isEmpty) {
      orders = const [];
      failed = false;
      notifyListeners();
      return;
    }
    loading = true;
    failed = false;
    notifyListeners();
    try {
      orders = await repository.listOrders(accessToken: token);
    } on BuyerOrderFailure {
      failed = true;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Cancels a waiting order. On failure the list is reloaded, so the row
  /// shows what the server holds now (the shop may have answered already).
  Future<bool> cancel(String orderId) async {
    final token = accessToken();
    if (token == null || busy.contains(orderId)) {
      return false;
    }
    busy.add(orderId);
    cancelFailed = false;
    notifyListeners();
    try {
      final updated = await repository.cancelOrder(
        accessToken: token,
        orderId: orderId,
      );
      orders = [
        for (final order in orders)
          if (order.orderId == orderId)
            BuyerOrder(
              orderId: order.orderId,
              status: updated.status,
              totalMinor: order.totalMinor,
              currencyCode: order.currencyCode,
              businessName: order.businessName,
              branchName: order.branchName,
              branchAddress: order.branchAddress,
              createdAt: order.createdAt,
              lines: order.lines,
            )
          else
            order,
      ];
      return true;
    } on BuyerOrderFailure {
      cancelFailed = true;
      busy.remove(orderId);
      await load();
      return false;
    } finally {
      busy.remove(orderId);
      notifyListeners();
    }
  }

  /// Forget everything (sign-out, account deletion).
  void clear() {
    orders = const [];
    failed = false;
    cancelFailed = false;
    busy.clear();
    notifyListeners();
  }
}
