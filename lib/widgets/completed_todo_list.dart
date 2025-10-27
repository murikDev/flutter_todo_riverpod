import 'package:flutter/material.dart';
import '../models/todo_item.dart';
import 'todo_card.dart';

class CompletedTodoList extends StatelessWidget {
  final List<TodoItem> todos;
  final bool isExpanded;
  final void Function(bool) onExpand;
  final bool isMultiSelecting;
  final Set<String> selectedIds;
  final void Function(String id) onSelect;
  final VoidCallback onMultiSelectToggle;
  final void Function(TodoItem todo) onEdit;
  final void Function(String id) onIncomplete;

  const CompletedTodoList({
    super.key,
    required this.todos,
    required this.isExpanded,
    required this.onExpand,
    required this.isMultiSelecting,
    required this.selectedIds,
    required this.onSelect,
    required this.onMultiSelectToggle,
    required this.onEdit,
    required this.onIncomplete,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: true,
        onExpansionChanged: onExpand,
        showTrailingIcon: false,
        leading: Icon(
          isExpanded ? Icons.keyboard_arrow_up_outlined : Icons.keyboard_arrow_down_outlined,
          color: Colors.white54,
        ),
        title: Text(
          'Tamamlananlar ${todos.length}',
          style: const TextStyle(color: Colors.white54, fontWeight: FontWeight.bold),
        ),
        children: [
          ListView.separated(
            shrinkWrap: true,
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
                onCheckboxChanged: (_) => onIncomplete(todo.id),
              );
            },
          ),
        ],
      ),
    );
  }
}
