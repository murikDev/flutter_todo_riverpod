import 'package:flutter/material.dart';
import 'todo_card.dart';

class TodoList extends StatelessWidget {
  final List todos;
  final Set<String> selectedIds;
  final bool isMultiSelecting;
  final Function(String) onTap;
  final Function(String) onLongPress;
  final Function(String) onCheckboxToggle;

  const TodoList({
    super.key,
    required this.todos,
    required this.selectedIds,
    required this.isMultiSelecting,
    required this.onTap,
    required this.onLongPress,
    required this.onCheckboxToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: todos.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final todo = todos[index];
        final isSelected = selectedIds.contains(todo.id);

        return TodoCard(
          id: todo.id,
          content: todo.content,
          isCompleted: todo.isComplited,
          isSelected: isSelected,
          isMultiSelecting: isMultiSelecting,
          onTap: () => onTap(todo.id),
          onLongPress: () => onLongPress(todo.id),
          onCheckboxChanged: (_) => onCheckboxToggle(todo.id),
        );
      },
    );
  }
}
