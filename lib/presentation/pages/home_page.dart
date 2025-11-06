import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../presentation/cubit/cart_cubit.dart';
import '../../presentation/cubit/cart_state.dart';
import '../../core/drinks/drink_cache.dart';
import '../../core/drinks/drink_decorators.dart';
import '../../core/payment/payment_cubit.dart';
import '../../core/chain/order.dart';
import '../../core/chain/handlers.dart';
import '../../core/printer/legacy_adapter.dart';
import '../../core/auth/android_auth.dart';
// import '../../core/auth/platform_auth.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final cartCubit = context.read<CartCubit>();
    final payCubit = context.read<PaymentCubit>();
    final printer = LegacyPrinterAdapter();
    final auth = AndroidAuth(); // Bridge (Android)

    return Scaffold(
      appBar: AppBar(title: const Text('☕ Smart Café'), centerTitle: true),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (ctx, state) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // 1️⃣ اختيار المشروب
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'قهوة + حليب + سكر',
                      style: TextStyle(fontSize: 16),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // Decorator + Flyweight
                        final base = DrinkCache.get('coffee');
                        final drink = WithSugar(WithMilk(base));
                        cartCubit.addItem(drink.description(), drink.cost());
                      },
                      child: const Text('أضِف'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // 2️⃣ عرض السلة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'إجمالي: ${state.total.toStringAsFixed(2)} د.ع',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => cartCubit.undoLast(priceOfLast: 1),
                      child: const Text('تراجع'),
                    ),
                  ],
                ),
                const Divider(),

                // 3️⃣ اختيار طريقة الدفع
                BlocBuilder<PaymentCubit, PaymentState>(
                  builder: (context, payState) {
                    return DropdownButton<String>(
                      value: payState.selectedType,
                      items: const [
                        DropdownMenuItem(
                          value: 'card',
                          child: Text('💳 بطاقة'),
                        ),
                        DropdownMenuItem(
                          value: 'wallet',
                          child: Text('📱 محفظة'),
                        ),
                        DropdownMenuItem(
                          value: 'crypto',
                          child: Text('₿ كريبتو'),
                        ),
                      ],
                      onChanged: (v) => context
                          .read<PaymentCubit>()
                          .selectMethod(v ?? 'card'),
                    );
                  },
                ),
                const SizedBox(height: 20),

                // 4️⃣ زر الدفع مع المصادقة والطباعة
                ElevatedButton.icon(
                  icon: const Icon(Icons.payment),
                  label: const Text('ادفع الآن'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () async {
                    if (state.items.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('🛒 السلة فارغة')),
                      );
                      return;
                    }

                    // 🧠 المصادقة قبل الدفع (Bridge Pattern)
                    final isAuth = await auth.authenticate('تأكيد الدفع');
                    if (!isAuth) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('🚫 تم إلغاء العملية')),
                      );
                      return;
                    }

                    // 🔗 معالجة الطلب (Chain of Responsibility)
                    final chain = StockHandler()
                      ..linkWith(PaymentHandler())
                      ..linkWith(PrintReceiptHandler());
                    chain.handle(
                      Order(inStock: true, paymentOk: true, total: state.total),
                    );

                    // 🏭 تنفيذ الدفع (Factory + Strategy)
                    final ok = await payCubit.pay(state.total);

                    // 🧾 الطباعة (Adapter)
                    if (ok) {
                      await printer.printInvoice({
                        'title': 'فاتورة Smart Café',
                        'total': state.total,
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('✅ تمت العملية بنجاح')),
                      );
                      cartCubit.clearCart();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('❌ فشل الدفع')),
                      );
                    }
                  },
                ),
                const SizedBox(height: 20),

                // 5️⃣ عرض محتويات السلة
                Expanded(
                  child: ListView.builder(
                    itemCount: state.items.length,
                    itemBuilder: (_, i) => ListTile(
                      leading: const Icon(Icons.local_drink),
                      title: Text(state.items[i]),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
