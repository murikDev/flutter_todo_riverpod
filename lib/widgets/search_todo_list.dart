import 'package:flutter/material.dart';
import '../models/todo_item.dart';
import 'todo_card.dart';

class SearchTodoList extends StatelessWidget {
  final List<TodoItem> searchResults;
  final void Function(TodoItem todo) onTap;
  final void Function(String id) onComplete;

  const SearchTodoList({
    super.key,
    required this.searchResults,
    required this.onTap,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: searchResults.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, index) {
        final todo = searchResults[index];
        return TodoCard(
          id: todo.id,
          content: todo.content,
          isCompleted: todo.isComplited,
          isSelected: false,
          isMultiSelecting: false,
          onTap: () => onTap(todo),
          onLongPress: null,
          onCheckboxChanged: (_) => onComplete(todo.id),
        );
      },
    );
  }
}
