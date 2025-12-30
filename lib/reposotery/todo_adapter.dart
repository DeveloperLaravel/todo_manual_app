import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/reposotery/todo.dart';

class TodoAdapter extends TypeAdapter<Todo> {
  @override
  final int typeId = 0;
  @override
  Todo read(BinaryReader reader) {
    final title = reader.readString();
    final isDone = reader.readBool();
    return Todo(title, isDone);
  }

  @override
  void write(BinaryWriter writer, Todo obj) {
    writer.writeString(obj.title);
    writer.writeBool(obj.isDone);
  }
}
