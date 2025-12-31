import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_manual_app/nourmal/bloc/todo_event.dart';
import 'nourmal/bloc/nourmal/todo.dart';
import 'nourmal/bloc/nourmal/todo_page.dart';
import 'nourmal/bloc/todo_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TodoAdapter());
  final box = await Hive.openBox<Todo>('todos');
  // await configureDependencies();

  runApp(MyApp(todoBox: box));
}

class MyApp extends StatelessWidget {
  final Box<Todo> todoBox;
  const MyApp({super.key, required this.todoBox});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo Bloc App',
      home: BlocProvider(
        create: (context) => TodoBloc(todoBox)..add(LoadTodos()),
        child: TodoPage(),
      ),
    );
  }
}
