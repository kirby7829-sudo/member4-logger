// lib/payment_gateway.dart
abstract class PaymentGateway {
  /// Process a payment of [amount].
  /// Implementations decide how to handle it (real send, mock record, etc).
  void processPayment(double amount);
}
