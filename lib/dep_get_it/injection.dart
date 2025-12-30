import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/dep_get_it/todo.dart';
import 'package:todo_manual_app/dep_get_it/todo_repository.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // تسجيل Box
  getIt.registerSingleton<Box<Todo>>(Hive.box<Todo>('todos'));

  // تسجيل Repository
  getIt.registerLazySingleton<TodoRepository>(
    () => TodoRepository(getIt<Box<Todo>>()),
  );
}
