/// Where an accepted order is on its way to the buyer, as the server says.
enum OrderFulfillment {
  notStarted('not_started'),
  inProgress('in_progress'),
  ready('ready'),
  outForDelivery('out_for_delivery'),
  fulfilled('fulfilled'),
  unknown('unknown');

  const OrderFulfillment(this.wireValue);

  final String wireValue;

  static OrderFulfillment fromWire(Object? value) {
    for (final step in values) {
      if (step.wireValue == value) {
        return step;
      }
    }
    return unknown;
  }

  /// The shop has not yet said the order is waiting for pickup.
  bool get canMarkReady => this == notStarted || this == inProgress;

  /// The shop has not yet handed the order over.
  bool get canHandOver => canSendOut || this == outForDelivery;

  /// The shop has not yet sent the order to the buyer.
  bool get canSendOut => canMarkReady || this == ready;
}
