import 'package:flutter/foundation.dart';
import 'package:qoshni/features/orders/domain/buyer_order.dart';
import 'package:qoshni/features/orders/domain/order_payment.dart';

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
  bool payFailed = false;
  bool reviewFailed = false;
  List<BuyerOrder> orders = const [];

  /// Order ids with a request in flight.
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

  /// The page to pay this order on, or null when the server refused. Nothing
  /// is charged here, and the order shows as paid only once the server says so.
  Future<Uri?> paymentLink(
    String orderId,
    OnlinePaymentProvider provider,
  ) async {
    final token = accessToken();
    if (token == null || busy.contains(orderId)) {
      return null;
    }
    busy.add(orderId);
    payFailed = false;
    notifyListeners();
    try {
      return await repository.onlinePaymentLink(
        accessToken: token,
        orderId: orderId,
        provider: provider,
      );
    } on BuyerOrderFailure {
      payFailed = true;
      await load();
      return null;
    } finally {
      busy.remove(orderId);
      notifyListeners();
    }
  }

  /// Sends a review, then shows the order as the server holds it now.
  Future<bool> review(String orderId, {required int rating, String? text}) async {
    final token = accessToken();
    if (token == null || busy.contains(orderId)) {
      return false;
    }
    busy.add(orderId);
    reviewFailed = false;
    notifyListeners();
    try {
      await repository.reviewOrder(
        accessToken: token,
        orderId: orderId,
        rating: rating,
        text: text,
      );
      return true;
    } on BuyerOrderFailure {
      reviewFailed = true;
      return false;
    } finally {
      busy.remove(orderId);
      await load();
    }
  }

  /// Forget everything (sign-out, account deletion).
  void clear() {
    orders = const [];
    failed = false;
    cancelFailed = false;
    payFailed = false;
    reviewFailed = false;
    busy.clear();
    notifyListeners();
  }
}
