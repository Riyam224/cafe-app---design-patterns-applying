// TODO: Implement payment_factory
import 'payment_strategy.dart';

// 🏭 Factory: اختيار الكلاس المناسب بناءً على النوع
class PaymentFactory {
  static PaymentStrategy create(String type) {
    switch (type) {
      case 'wallet':
        return WalletPayment();
      case 'crypto':
        return CryptoPayment();
      default:
        return CardPayment();
    }
  }
}
