import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/get_it/todo.dart';

class TodoRepository {
  final Box<Todo> box;

  TodoRepository(this.box);

  void addTodo(String title) {
    box.add(Todo(title, false));
  }

  void toggleTodo(int index) {
    final todo = box.getAt(index);
    if (todo != null) {
      box.putAt(index, todo.copyWith(isDone: !todo.isDone));
    }
  }

  void deleteTodo(int index) {
    box.deleteAt(index);
  }

  ValueListenable<Box<Todo>> listenable() {
    return box.listenable();
  }
}
