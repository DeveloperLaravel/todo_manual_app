import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/get_it/todo.dart';
import 'package:todo_manual_app/get_it/todo_repository.dart';

final getIt = GetIt.instance;

Future<void> setupDI() async {
  // Box
  getIt.registerSingleton<Box<Todo>>(Hive.box<Todo>('todos'));

  // Repository
  getIt.registerLazySingleton<TodoRepository>(
    () => TodoRepository(getIt<Box<Todo>>()),
  );
}
