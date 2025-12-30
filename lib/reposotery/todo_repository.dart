import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/reposotery/todo.dart';

class TodoRepository {
  final Box<Todo> _box;

  TodoRepository(this._box);

  List<Todo> getTodos() {
    return _box.values.toList();
  }

  void addTodo(String title) {
    _box.add(Todo(title, false));
  }

  void toggleTodo(int index) {
    final todo = _box.getAt(index);
    if (todo != null) {
      _box.putAt(index, todo.copyWith(isDone: !todo.isDone));
    }
  }

  void deleteTodo(int index) {
    _box.deleteAt(index);
  }

  ValueListenable<Box<Todo>> listenable() {
    return _box.listenable();
  }
}
