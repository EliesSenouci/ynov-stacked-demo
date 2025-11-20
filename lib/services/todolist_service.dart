import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demo/models/todo.dart';

class TodolistService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Todo> todos = [
    Todo(title: 'Todo 1'),
  ];

  Future<List<Todo>> fetchTodos() async {
    todos.clear();
    QuerySnapshot querySnapshot = await _firestore.collection('todos').get();
    for (var doc in querySnapshot.docs) {
      todos.add(Todo.fromJson(doc.data() as Map<String, dynamic>));
    }
    return todos;
  }

  Future<void> addTodo(Todo todo) async {
    await _firestore.collection('todos').add(
      {
        'title': todo.title,
        'completed': todo.completed,
      },
    );
  }
}
