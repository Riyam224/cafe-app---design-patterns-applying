// TODO: Implement drink_base
// الكلاس الأساسي لكل المشروبات
abstract class Drink {
  double cost(); // السعر
  String description(); // الوصف
}

// مشروب القهوة الأساسي
class Coffee implements Drink {
  @override
  double cost() => 10;

  @override
  String description() => 'قهوة';
}

// مشروب الشاي الأساسي
class Tea implements Drink {
  @override
  double cost() => 8;

  @override
  String description() => 'شاي';
}
