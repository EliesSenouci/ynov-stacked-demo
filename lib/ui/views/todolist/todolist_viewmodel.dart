import 'package:demo/app/app.locator.dart';
import 'package:demo/models/todo.dart';
import 'package:demo/services/todolist_service.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

class TodolistViewModel extends BaseViewModel {
  final TodolistService todolistService = locator<TodolistService>();

  TextEditingController todoController = TextEditingController();

  Future<List<Todo>> getTodos() async {
    return await todolistService.fetchTodos();
  }

  Future<void> addTodo() async {
    Todo todo = Todo(title: todoController.text);
    await todolistService.addTodo(todo);
    notifyListeners();
  }
}
