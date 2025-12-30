class Todo {
  final String title;
  final bool isDone;

  Todo(this.title, this.isDone);
}

// import 'package:hive/hive.dart';

// part 'todo.g.dart'; // سيتم توليده بواسطة build_runner

// @HiveType(typeId: 0)
// class Todo {
//   @HiveField(0)
//   final String title;

//   @HiveField(1)
//   final bool isDone;

//   Todo(this.title, this.isDone);
// }
