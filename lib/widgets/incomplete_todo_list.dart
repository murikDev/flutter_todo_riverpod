import 'package:flutter/material.dart';
import '../models/todo_item.dart';
import 'todo_card.dart';

class IncompleteTodoList extends StatelessWidget {
  final List<TodoItem> todos;
  final bool isMultiSelecting;
  final Set<String> selectedIds;
  final void Function(String id) onSelect;
  final VoidCallback onMultiSelectToggle;
  final void Function(TodoItem todo) onEdit;
  final void Function(String id) onComplete;

  const IncompleteTodoList({
    super.key,
    required this.todos,
    required this.isMultiSelecting,
    required this.selectedIds,
    required this.onSelect,
    required this.onMultiSelectToggle,
    required this.onEdit,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: todos.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, index) {
        final todo = todos[index];
        final isSelected = selectedIds.contains(todo.id);

        return TodoCard(
          id: todo.id,
          content: todo.content,
          isCompleted: todo.isComplited,
          isSelected: isSelected,
          isMultiSelecting: isMultiSelecting,
          onTap: () {
            if (isMultiSelecting) {
              onSelect(todo.id);
            } else {
              onEdit(todo);
            }
          },
          onLongPress: () {
            onMultiSelectToggle();
            onSelect(todo.id);
          },
          onCheckboxChanged: (_) => onComplete(todo.id),
        );
      },
    );
  }
}
