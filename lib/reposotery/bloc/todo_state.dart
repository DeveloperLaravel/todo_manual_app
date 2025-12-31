import 'package:equatable/equatable.dart';

import '../../nourmal/bloc/nourmal/todo.dart';

class TodoState extends Equatable {
  final List<Todo> todos;
  const TodoState(this.todos);
  @override
  List<Object?> get props => [todos];
}
