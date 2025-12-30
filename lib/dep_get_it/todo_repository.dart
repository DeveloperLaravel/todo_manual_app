import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/dep_get_it/todo.dart';

class TodoRepository {
  final Box<Todo> box;

  TodoRepository(this.box);

  void addTodo(String title) {
    box.add(Todo(title, false));
  }

  void toggleDone(int index) {
    final todo = box.getAt(index);
    if (todo != null) {
      box.putAt(index, Todo(todo.title, !todo.isDone));
    }
  }

  void deleteTodo(int index) {
    box.deleteAt(index);
  }

  ValueListenable<Box<Todo>> listenable() {
    return box.listenable();
  }
}
