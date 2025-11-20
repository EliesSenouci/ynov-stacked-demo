class Todo {
  Todo({
    required this.title,
    this.completed = false,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      title: json['title'] ?? '',
      completed: json['completed'] ?? false,
    );
  }

  final String title;
  final bool completed;
}
