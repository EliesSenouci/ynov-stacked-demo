import 'package:demo/models/todo.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'todolist_viewmodel.dart';

class TodolistView extends StackedView<TodolistViewModel> {
  const TodolistView({Key? key}) : super(key: key);

  @override
  Widget builder(
      BuildContext context, TodolistViewModel viewModel, Widget? child) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todolist'),
      ),
      body: Container(
        padding: const EdgeInsets.only(left: 25.0, right: 25.0),
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<List<Todo>>(
                future: viewModel.getTodos(),
                builder: (context, AsyncSnapshot<List<Todo>> snapshot) {
                  if (snapshot.hasData) {
                    List<Todo> todos = snapshot.data ?? [];
                    return ListView.builder(
                        itemCount: todos.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(todos[index].title),
                            trailing: IconButton(
                              onPressed: () {
                                //viewModel.deleteTodo(todos[index]);
                              },
                              icon: const Icon(Icons.check_box),
                            ),
                          );
                        });
                  } else {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                    //return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
            FormTodo(
              todoController: viewModel.todoController,
              addTodo: viewModel.addTodo,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  @override
  TodolistViewModel viewModelBuilder(BuildContext context) =>
      TodolistViewModel();
}

class FormTodo extends StatelessWidget {
  FormTodo({
    super.key,
    required this.todoController,
    required this.addTodo,
  });

  TextEditingController todoController;
  Function addTodo;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: todoController,
            decoration: const InputDecoration(
              hintText: 'Add a new todo',
            ),
          ),
        ),
        ElevatedButton(
          onPressed: () {
            addTodo();
          },
          child: const Text('Add Todo'),
        ),
      ],
    );
  }
}
