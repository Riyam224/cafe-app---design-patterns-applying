// TODO: Implement payment_strategy
// 🧠 Strategy: تعريف سلوك الدفع المشترك
abstract class PaymentStrategy {
  Future<bool> pay(double amount);
}

// الدفع بالبطاقة
class CardPayment implements PaymentStrategy {
  @override
  Future<bool> pay(double amount) async {
    print('💳 الدفع بالبطاقة بمبلغ $amount د.ع');
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}

// الدفع بالمحفظة الإلكترونية
class WalletPayment implements PaymentStrategy {
  @override
  Future<bool> pay(double amount) async {
    print('📱 الدفع بالمحفظة بمبلغ $amount د.ع');
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}

// الدفع بالعملة الرقمية
class CryptoPayment implements PaymentStrategy {
  @override
  Future<bool> pay(double amount) async {
    print('₿ الدفع بالكريبتو بمبلغ $amount د.ع');
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}
