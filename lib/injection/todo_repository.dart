import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:todo_manual_app/injection/todo.dart';

@lazySingleton
class TodoRepository {
  final Box<Todo> box;

  TodoRepository(this.box);

  void addTodo(String title) {
    box.add(Todo(title, false));
  }

  void toggleTodo(int index) {
    final todo = box.getAt(index)!;
    box.putAt(index, Todo(todo.title, !todo.isDone));
  }

  void deleteTodo(int index) {
    box.deleteAt(index);
  }

  ValueListenable<Box<Todo>> listenable() => box.listenable();
}
