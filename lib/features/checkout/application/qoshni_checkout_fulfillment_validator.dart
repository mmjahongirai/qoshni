import 'package:qoshni/features/checkout/domain/qoshni_cart_item.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_fulfillment_type.dart';

enum QoshniCheckoutFulfillmentValidation {
  supported,
  emptyCart,
  deliveryWithServiceItems,
  serviceAtLocationWithProductOnlyCart,
}

QoshniCheckoutFulfillmentValidation validateCheckoutFulfillment({
  required QoshniCheckoutFulfillmentType fulfillment,
  required List<QoshniCartItem> items,
}) {
  if (items.isEmpty) {
    return QoshniCheckoutFulfillmentValidation.emptyCart;
  }

  final hasService = items.any((item) => item.product.isService);
  final hasProduct = items.any((item) => !item.product.isService);

  switch (fulfillment) {
    case QoshniCheckoutFulfillmentType.delivery:
      if (hasService) {
        return QoshniCheckoutFulfillmentValidation.deliveryWithServiceItems;
      }
      return QoshniCheckoutFulfillmentValidation.supported;
    case QoshniCheckoutFulfillmentType.serviceAtLocation:
      if (hasProduct && !hasService) {
        return QoshniCheckoutFulfillmentValidation
            .serviceAtLocationWithProductOnlyCart;
      }
      return QoshniCheckoutFulfillmentValidation.supported;
    case QoshniCheckoutFulfillmentType.pickup:
      return QoshniCheckoutFulfillmentValidation.supported;
  }
}
