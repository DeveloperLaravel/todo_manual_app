class Todo {
  final String title;
  final bool isDone;

  Todo(this.title, this.isDone);

  Todo copyWith({String? title, bool? isDone}) {
    return Todo(title ?? this.title, isDone ?? this.isDone);
  }
}
