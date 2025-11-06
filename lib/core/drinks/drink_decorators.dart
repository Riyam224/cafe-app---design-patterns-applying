// TODO: Implement drink_decorators
import 'drink_base.dart';

// Decorator base: يضيف ميزات على المشروب بدون تعديل الكود الأصلي
abstract class DrinkDecorator implements Drink {
  final Drink base;
  DrinkDecorator(this.base);
}

// إضافة الحليب
class WithMilk extends DrinkDecorator {
  WithMilk(super.base);

  @override
  double cost() => base.cost() + 2;

  @override
  String description() => '${base.description()} + حليب';
}

// إضافة السكر
class WithSugar extends DrinkDecorator {
  WithSugar(super.base);

  @override
  double cost() => base.cost() + 1;

  @override
  String description() => '${base.description()} + سكر';
}

// إضافة الهيل
class WithCardamom extends DrinkDecorator {
  WithCardamom(super.base);

  @override
  double cost() => base.cost() + 1.5;

  @override
  String description() => '${base.description()} + هيل';
}
