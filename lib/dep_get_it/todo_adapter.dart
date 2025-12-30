import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/dep_get_it/todo.dart';

class TodoAdapter extends TypeAdapter<Todo> {
  @override
  final int typeId = 0;

  @override
  Todo read(BinaryReader reader) {
    return Todo(reader.readString(), reader.readBool());
  }

  @override
  void write(BinaryWriter writer, Todo obj) {
    writer.writeString(obj.title);
    writer.writeBool(obj.isDone);
  }
}
