// TODO: Implement handlers
import 'order.dart';

abstract class Handler {
  Handler? next;

  Handler linkWith(Handler n) {
    next = n;
    return n;
  }

  void handle(Order order) {
    next?.handle(order);
  }
}

class StockHandler extends Handler {
  @override
  void handle(Order order) {
    if (!order.inStock) {
      print('❌ الطلب غير متوفر في المخزون');
      return;
    }
    print('✅ تحقق المخزون تم بنجاح');
    super.handle(order);
  }
}

class PaymentHandler extends Handler {
  @override
  void handle(Order order) {
    if (!order.paymentOk) {
      print('❌ فشل عملية الدفع');
      return;
    }
    print('✅ الدفع ناجح');
    super.handle(order);
  }
}

class PrintReceiptHandler extends Handler {
  @override
  void handle(Order order) {
    print('🧾 جاري طباعة الفاتورة بمبلغ ${order.total}');
  }
}
