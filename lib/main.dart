import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo_manual_app/injection/injection.dart';
import 'package:todo_manual_app/injection/todo.dart';
import 'package:todo_manual_app/injection/todo_adapter.dart';
import 'package:todo_manual_app/injection/todo_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(TodoAdapter());

  // final box = await Hive.openBox<Todo>('todos');
  // final repository = TodoRepository(box); // 👈 DI يدوي
  // await Hive.openBox<Todo>('todos');
  // 🔹 تفعيل Injectable + get_it
  await Hive.openBox<Todo>('todos');
  await configureDependencies();

  // await setupDependencies();
  // 👈 get_it
  runApp(MyApp());

  // runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: TodoPage());
  }
}
