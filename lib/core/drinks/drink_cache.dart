// TODO: Implement drink_cache
import 'drink_base.dart';

// Flyweight: يعيد استخدام كائنات المشروبات الأساسية لتقليل استهلاك الذاكرة
class DrinkCache {
  static final Map<String, Drink> _cache = {
    'coffee': Coffee(),
    'tea': Tea(),
  };

  static Drink get(String key) {
    print('📦 Using cached drink: $key');
    return _cache[key]!;
  }
}
