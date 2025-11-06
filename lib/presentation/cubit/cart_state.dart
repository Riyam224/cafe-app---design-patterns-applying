class CartState {
  final List<String> items;
  final double total;

  const CartState({required this.items, required this.total});

  // ✅ هذا هو الـ named constructor المطلوب
  factory CartState.initial() {
    return const CartState(items: [], total: 0);
  }

  // ✅ لنسخ الحالة عند التحديث
  CartState copyWith({List<String>? items, double? total}) {
    return CartState(items: items ?? this.items, total: total ?? this.total);
  }
}
