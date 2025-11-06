import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartState.initial());

  // إضافة منتج للسلة
  void addItem(String name, double price) {
    final newItems = List<String>.from(state.items)..add(name);
    final newTotal = state.total + price;
    emit(state.copyWith(items: newItems, total: newTotal));
  }

  // ✅ دالة التراجع (Undo) بعد التعديل
  void undoLast({double? priceOfLast}) {
    if (state.items.isEmpty) return;

    // إزالة آخر عنصر من القائمة
    final newList = List<String>.from(state.items)..removeLast();

    // تقليل الإجمالي
    final newTotal = state.total - (priceOfLast ?? 0);

    emit(state.copyWith(items: newList, total: newTotal));
  }

  // مسح السلة تماماً
  void clearCart() {
    emit(state.copyWith(items: [], total: 0));
  }
}
