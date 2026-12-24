import 'package:flutter/foundation.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';
import 'package:qoshni/features/checkout/domain/qoshni_delivery_target.dart';
import 'package:qoshni/features/checkout/domain/qoshni_price_quote.dart';
import 'package:qoshni/features/checkout/domain/qoshni_server_price.dart';

typedef QoshniServerPriceFetch = Future<QoshniServerPrice?> Function(
  List<QoshniPriceLineSnapshot> lines,
  QoshniCheckoutFulfillmentType fulfillment,
  QoshniDeliveryTarget target,
);

/// The server's price for the cart being checked out.
class QoshniCheckoutPriceController extends ChangeNotifier {
  QoshniCheckoutPriceController({required this.fetch});

  final QoshniServerPriceFetch fetch;

  QoshniServerPrice? _price;
  QoshniCheckoutFulfillmentType? _fulfillment;
  bool _loading = false;
  int _request = 0;

  /// Null until the server has answered.
  QoshniServerPrice? get price => _price;
  bool get loading => _loading;

  bool get isDelivery => _fulfillment == QoshniCheckoutFulfillmentType.delivery;

  /// False only when the server would refuse the order for sure.
  bool get canOrder =>
      !_loading &&
      (_price?.meetsMinimum ?? true) &&
      (_price?.deliveryAvailable ?? true);

  Future<void> load(
    List<QoshniPriceLineSnapshot> lines,
    QoshniCheckoutFulfillmentType fulfillment, [
    QoshniDeliveryTarget target = const QoshniDeliveryTarget(),
  ]) async {
    final request = ++_request;
    // An older price may belong to a different cart.
    _price = null;
    _fulfillment = fulfillment;
    _loading = lines.isNotEmpty;
    notifyListeners();
    if (lines.isEmpty) {
      return;
    }
    final result = await fetch(lines, fulfillment, target);
    if (request != _request) {
      return;
    }
    _price = result;
    _loading = false;
    notifyListeners();
  }

  /// Whether the buyer has already seen the total of [quoted]. If not, it is
  /// shown now and the order must wait for another tap.
  bool confirmSeen(QoshniServerPrice quoted) {
    if (_price?.totalMinor == quoted.totalMinor) {
      return true;
    }
    _request++;
    _loading = false;
    _price = QoshniServerPrice(
      subtotalMinor: quoted.subtotalMinor,
      discountMinor: quoted.discountMinor,
      totalMinor: quoted.totalMinor,
      deliveryFeeMinor: quoted.deliveryFeeMinor,
      minimumOrderMinor: _price?.minimumOrderMinor,
    );
    notifyListeners();
    return false;
  }
}
