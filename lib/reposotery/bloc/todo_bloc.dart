import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_manual_app/reposotery/bloc/todo_event.dart';
import 'package:todo_manual_app/reposotery/bloc/todo_state.dart';

import '../todo_repository.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository;

  TodoBloc(this.repository) : super(const TodoState([])) {
    on<LoadTodos>((event, emit) {
      emit(TodoState(repository.getTodos()));
    });
  }
}
