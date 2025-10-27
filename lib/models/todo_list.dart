import 'package:riverpod_study/models/todo_item.dart';

class TodoListState {
  final List<TodoItem> incompleteTodos;
  final List<TodoItem> completedTodos;

  final bool isUpdating;
  final String? selectedId;

  const TodoListState({
    required this.incompleteTodos,
    required this.completedTodos,
    this.isUpdating = false,
    this.selectedId,
  });

  TodoListState copyWith({
    List<TodoItem>? incompleteTodos,
    List<TodoItem>? completedTodos,
    bool? isUpdating,
    String? selectedId,
  }) {
    return TodoListState(
      incompleteTodos: incompleteTodos ?? this.incompleteTodos,
      completedTodos: completedTodos ?? this.completedTodos,
      isUpdating: isUpdating ?? this.isUpdating,
      selectedId: selectedId ?? this.selectedId,
    );
  }

}
