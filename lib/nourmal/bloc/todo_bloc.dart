import 'package:hive/hive.dart';
import 'package:bloc/bloc.dart';
import 'package:todo_manual_app/nourmal/bloc/nourmal/todo.dart';

import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final Box<Todo> todoBox;
  //  = Hive.box<Todo>('todos');

  TodoBloc(this.todoBox) : super(TodoInitial()) {
    on<LoadTodos>((event, emit) {
      emit(TodoLoaded(todoBox.values.toList()));
    });

    on<AddTodoEvent>((event, emit) {
      final todo = Todo(event.title, false);
      todoBox.add(todo);
      emit(TodoLoaded(todoBox.values.toList()));
    });

    on<ToggleTodoEvent>((event, emit) {
      final todo = todoBox.getAt(event.index)!;
      todoBox.putAt(event.index, Todo(todo.title, !todo.isDone));
      emit(TodoLoaded(todoBox.values.toList()));
    });

    on<DeleteTodoEvent>((event, emit) {
      todoBox.deleteAt(event.index);
      emit(TodoLoaded(todoBox.values.toList()));
    });
  }
}
