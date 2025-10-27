import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:collection/collection.dart';

import '../models/todo_item.dart';
import '../models/todo_list.dart';

class TodoController extends StateNotifier<TodoListState> {
  TodoController() : super(const TodoListState(incompleteTodos: [], completedTodos: []));

  void addTodo(String content) {
    if (content.trim().isEmpty) return;

    final newItem = TodoItem(
        id: DateTime.now().toString(),
        content: content,
        isComplited: false,
        createdAt: DateTime.now()
    );

    final newIncompleteTodos = [...state.incompleteTodos, newItem];

    state = state.copyWith(incompleteTodos: newIncompleteTodos);
  }

  TodoItem? getTodoItemById (String id) {
    final List<TodoItem> allTodos = [
      ...state.incompleteTodos,
      ...state.completedTodos,
    ];
    return allTodos.firstWhereOrNull(
            (item) => item.id == id
    );
  }

  void deleteSelectedTodos(Set<String> ids) {
    final List<TodoItem> cleanIncompleteCopy = state.incompleteTodos
        .where((task) => !ids.contains(task.id))
        .toList();

    final List<TodoItem> cleanCompleteCopy = state.completedTodos
        .where((task) => !ids.contains(task.id))
        .toList();

    state = state.copyWith(incompleteTodos: cleanIncompleteCopy, completedTodos: cleanCompleteCopy);
  }

  void update(String id, String content, bool isComplete) {

    if (isComplete) {
      final newItems = state.completedTodos.map((item) {

        if (item.id == id) {
          return item.copyWith(content: content);
        }
        return item;
      }).toList();

      state = state.copyWith(
        completedTodos: newItems,
        isUpdating: false,
        selectedId: null,
      );
    } else {
      final newItems = state.incompleteTodos.map((item) {

        if (item.id == id) {
          return item.copyWith(content: content);
        }
        return item;
      }).toList();

      state = state.copyWith(
        incompleteTodos: newItems,
        isUpdating: false,
        selectedId: null,
      );
    }
  }

  void markAsCompleted(String id) {
    final todo = state.incompleteTodos.firstWhereOrNull(
            (item) => item.id == id);

    if (todo == null) {
      return;
    }

    final completeTodo = todo.copyWith(
        isComplited: true,
        completedAt: DateTime.now()
    );

    final newIncompliteTodos = state.incompleteTodos.where(
            (todo) => todo.id != id
    ).toList();

    final newComplitedTodos = [...state.completedTodos, completeTodo];

    state = state.copyWith(
        incompleteTodos: newIncompliteTodos,
        completedTodos: newComplitedTodos
    );
  }

  void markAsIncompleted(String id) {
    final todo = state.completedTodos.firstWhereOrNull(
            (item) => item.id == id
    );
    if (todo == null) {
      return;
    }

    final incompleteTodo = todo.copyWith(
        isComplited: false,
        completedAt: null
    );

    final newCompletedTodos = state.completedTodos.where(
            (todo) => todo.id != id
    ).toList();

    final newInComplitedTodos = [...state.incompleteTodos, incompleteTodo];

    state = state.copyWith(
        incompleteTodos: newInComplitedTodos,
        completedTodos: newCompletedTodos
    );
  }
}

final todoListControllerProvider = StateNotifierProvider<TodoController, TodoListState>(
        (ref) => TodoController()
);