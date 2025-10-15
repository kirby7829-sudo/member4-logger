// lib/main.dart
import 'payment_processor.dart';
import 'real_gateway.dart';
import 'mock_gateway.dart';
// test edit by member 4


void main() {
  print('--- Demo: PaymentProcessor with RealGateway ---');
  var real = RealGateway();
  var processorReal = PaymentProcessor(real);
  processorReal.makePayment(250.0);
  processorReal.refundPayment(50.0);

  print('\n--- Demo: PaymentProcessor with MockGateway (Member 4) ---');
  var mock = MockGateway();
  var processorMock = PaymentProcessor(mock);
  processorMock.makePayment(100.0);
  processorMock.refundPayment(20.5);

  // Show mock's recorded log so grader can verify behavior
  mock.showLog();
}
