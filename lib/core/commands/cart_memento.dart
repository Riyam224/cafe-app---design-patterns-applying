// TODO: Implement cart_memento
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartSnapshot {
  final List<String> items;
  final double total;
  CartSnapshot(this.items, this.total);

  Map<String, dynamic> toJson() => {'items': items, 'total': total};
  static CartSnapshot fromJson(Map<String, dynamic> json) =>
      CartSnapshot(List<String>.from(json['items']), json['total']);
}

class CartMementoStore {
  static const _key = 'cart_snapshot';

  static Future<void> save(CartSnapshot snap) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(snap.toJson()));
  }

  static Future<CartSnapshot?> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    return CartSnapshot.fromJson(jsonDecode(raw));
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
