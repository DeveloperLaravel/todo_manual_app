import 'package:flutter/material.dart';
import 'package:todo_manual_app/depensice/todo_repostery.dart';

class TodoPage extends StatefulWidget {
  final TodoRepository repository;

  const TodoPage({super.key, required this.repository});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController controller = TextEditingController();

  void addTodo() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    widget.repository.addTodo(text);
    controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo Manual DI')),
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
              valueListenable: widget.repository.listenable(),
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
                        onChanged: (_) => widget.repository.toggleDone(index),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => widget.repository.deleteTodo(index),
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
