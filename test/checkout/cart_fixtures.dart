import 'package:qoshni/features/checkout/application/qoshni_cart_service.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_item.dart';
import 'package:qoshni/features/checkout/domain/qoshni_cart_line_reference.dart';
import 'package:qoshni/features/checkout/domain/qoshni_universal_cart.dart';

const bread = QoshniCartProduct(
  title: 'Bread',
  businessTitle: 'Bakery',
  unitPriceSom: 8000,
  isService: false,
);
const plumbing = QoshniCartProduct(
  title: 'Leak repair',
  businessTitle: 'Bakery',
  unitPriceSom: 90000,
  isService: true,
);

extension CartFixtures on QoshniCartService {
  QoshniCartMutationResult put(
    QoshniCartProduct product, {
    String shop = 'shop-1',
  }) =>
      addLine(
        reference: QoshniCartLineReference(
          businessStableId: shop,
          catalogItemStableId: product.title,
        ),
        product: product,
      );
}
