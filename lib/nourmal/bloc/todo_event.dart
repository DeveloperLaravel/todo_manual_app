import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class LoadTodos extends TodoEvent {}

class AddTodoEvent extends TodoEvent {
  final String title;
  AddTodoEvent(this.title);

  @override
  List<Object?> get props => [title];
}

class ToggleTodoEvent extends TodoEvent {
  final int index;
  const ToggleTodoEvent(this.index);
  @override
  List<Object?> get props => [index];
}

class DeleteTodoEvent extends TodoEvent {
  final int index;
  const DeleteTodoEvent(this.index);
  @override
  List<Object?> get props => [index];
}
