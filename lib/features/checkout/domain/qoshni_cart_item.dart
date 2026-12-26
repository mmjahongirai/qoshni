import 'package:qoshni/features/checkout/domain/qoshni_cart_line_reference.dart';
import 'package:qoshni/features/checkout/domain/qoshni_checkout_limits.dart';

/// What the buyer saw when adding the item. The server prices the order
/// itself, so an outdated price here is corrected at checkout.
class QoshniCartProduct {
  const QoshniCartProduct({
    required this.title,
    required this.businessTitle,
    required this.unitPriceSom,
    this.isService = false,
    this.photoUrl,
  });

  final String title;
  final String businessTitle;
  final int unitPriceSom;
  final bool isService;
  final String? photoUrl;
}

class QoshniCartItem {
  const QoshniCartItem({
    required this.reference,
    required this.product,
    required this.quantity,
  });

  final QoshniCartLineReference reference;
  final QoshniCartProduct product;
  final int quantity;

  int get subtotalSom => product.unitPriceSom * quantity;

  bool get hasValidQuantity =>
      quantity >= kQoshniCartMinLineQuantity &&
      quantity <= kQoshniCartMaxLineQuantity;

  QoshniCartItem copyWith({int? quantity}) {
    return QoshniCartItem(
      reference: reference,
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }
}
