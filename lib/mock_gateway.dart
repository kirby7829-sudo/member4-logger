// lib/mock_gateway.dart
import 'payment_gateway.dart';
// This is Member 4's code contribution

class MockGateway implements PaymentGateway {
  final List<String> log = [];

  @override
  void processPayment(double amount) {
    log.add('Processed $amount');
    print('[Mock] Recorded transaction: $amount');
  }

  // helper (not required by interface) to inspect recorded history
  void showLog() {
    print('--- MockGateway Log (${log.length}) ---');
    for (var line in log) {
      print(line);
    }
  }
}