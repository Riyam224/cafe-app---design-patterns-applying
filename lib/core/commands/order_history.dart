// TODO: Implement order_history
import 'command.dart';

class OrderHistory {
  final _stack = <Command>[];

  void run(Command c) {
    c.execute();
    _stack.add(c);
  }

  void undo() {
    if (_stack.isNotEmpty) {
      _stack.removeLast().undo();
    }
  }

  void clear() => _stack.clear();
}
