import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:todo_manual_app/injection/todo.dart';

@module
abstract class HiveModule {
  @preResolve
  Future<Box<Todo>> todoBox() async {
    return Hive.openBox<Todo>('todos');
  }
}
