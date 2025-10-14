// lib/real_gateway.dart
import 'payment_gateway.dart';

class RealGateway implements PaymentGateway {
  @override
  void processPayment(double amount) {
    print('[RealGateway] Processed payment: ₱$amount');
  }

  @override
  void refundPayment(double amount) {
    print('[RealGateway] Refunded payment: ₱$amount');
  }
}