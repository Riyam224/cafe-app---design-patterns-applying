// TODO: Implement command
abstract class Command {
  void execute();
  void undo();
}

class AddItemCommand implements Command {
  final List<String> list;
  final String item;
  AddItemCommand(this.list, this.item);

  @override
  void execute() => list.add(item);

  @override
  void undo() => list.remove(item);
}
