// TODO: Implement legacy_adapter
import 'package:flutter/services.dart';

// واجهة موحدة لكل الطابعات
abstract class InvoicePrinter {
  Future<void> printInvoice(Map<String, dynamic> invoice);
}

// المحول بين Flutter والطابعة القديمة (Java SDK)
class LegacyPrinterAdapter implements InvoicePrinter {
  static const _channel = MethodChannel('legacy_printer');

  @override
  Future<void> printInvoice(Map<String, dynamic> invoice) async {
    final text = '${invoice['title']}\nالمجموع: ${invoice['total']} د.ع';
    await _channel.invokeMethod('print_old', {'text': text});
  }
}
