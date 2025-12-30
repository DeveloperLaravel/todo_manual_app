import 'package:flutter/material.dart';
import 'package:todo_manual_app/dep_get_it/injection.dart';
import 'package:todo_manual_app/dep_get_it/todo_repository.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TodoRepository repository = getIt<TodoRepository>();

  final TextEditingController controller = TextEditingController();

  void addTodo() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    repository.addTodo(text);
    controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo + get_it')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(hintText: 'New Todo'),
                    onSubmitted: (_) => addTodo(),
                  ),
                ),
                IconButton(icon: const Icon(Icons.add), onPressed: addTodo),
              ],
            ),
          ),
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: repository.listenable(),
              builder: (_, box, __) {
                if (box.isEmpty) {
                  return const Center(child: Text('No Todos'));
                }

                return ListView.builder(
                  itemCount: box.length,
                  itemBuilder: (_, index) {
                    final todo = box.getAt(index)!;
                    return ListTile(
                      title: Text(
                        todo.title,
                        style: TextStyle(
                          decoration: todo.isDone
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      leading: Checkbox(
                        value: todo.isDone,
                        onChanged: (_) => repository.toggleDone(index),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => repository.deleteTodo(index),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
