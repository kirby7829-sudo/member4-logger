// lib/payment_processor.dart
import 'payment_gateway.dart';

class PaymentProcessor {
  final PaymentGateway gateway;
  PaymentProcessor(this.gateway);

  /// Make a normal payment
  void makePayment(double amount) {
    // pretend some processing logic here...
    print('[Processor] Starting payment: $amount');
    gateway.processPayment(amount);
  }

  /// Refund a payment (demonstrates calling the interface again)
  void refundPayment(double amount) {
    // for demo we treat refund as a negative payment or separate flow
    print('[Processor] Refunding: $amount');
    gateway.processPayment(-amount); // implementations decide how to react
  }
}
