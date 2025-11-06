// TODO: Implement menu_composite
// Composite: لتجميع العناصر داخل أقسام
abstract class MenuNode {
  void render();
}

class MenuItem implements MenuNode {
  final String name;
  final double price;

  MenuItem(this.name, this.price);

  @override
  void render() => print('   - $name (${price.toStringAsFixed(2)} د.ع)');
}

class MenuGroup implements MenuNode {
  final String name;
  final List<MenuNode> children = [];

  MenuGroup(this.name);

  void add(MenuNode node) => children.add(node);

  @override
  void render() {
    print('📂 $name');
    for (final c in children) {
      c.render();
    }
  }
}
