/// Where the money for an order is, as the server says.
enum OrderPayment {
  unpaid('unpaid'),
  pending('payment_pending'),
  paid('paid'),
  refunded('refunded'),
  unknown('unknown');

  const OrderPayment(this.wireValue);

  final String wireValue;

  static OrderPayment fromWire(Object? value) => values.firstWhere(
        (payment) => payment.wireValue == value,
        orElse: () => unknown,
      );
}

/// A way to pay online that this app knows.
enum OnlinePaymentProvider {
  payme('payme', 'Payme'),
  click('click', 'Click');

  const OnlinePaymentProvider(this.wireValue, this.label);

  final String wireValue;
  final String label;

  static List<OnlinePaymentProvider> listFromWire(Object? value) => [
        if (value is List)
          for (final provider in values)
            if (value.contains(provider.wireValue)) provider,
      ];
}
