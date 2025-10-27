import 'package:flutter/material.dart';

class TodoCard extends StatelessWidget {
  final String id;
  final String content;
  final bool isCompleted;
  final bool isSelected;
  final bool isMultiSelecting;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final ValueChanged<bool?> onCheckboxChanged;

  const TodoCard({
    super.key,
    required this.id,
    required this.content,
    required this.isCompleted,
    required this.isSelected,
    required this.isMultiSelecting,
    required this.onTap,
    this.onLongPress,
    required this.onCheckboxChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: Card(
        color: isSelected ? const Color(0xFF313131) : const Color(0xFF1f1f1f),
        elevation: 2.0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: InkWell(
          onLongPress: onLongPress,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: ListTile(
              leading: isMultiSelecting
                  ? const Icon(Icons.menu, color: Colors.white24)
                  : Checkbox(
                value: isCompleted,
                checkColor: Colors.white,
                activeColor: Colors.white38,
                onChanged: onCheckboxChanged,
                side: const BorderSide(color: Colors.white),
              ),
              trailing: isMultiSelecting
                  ? Icon(
                isSelected
                    ? Icons.check_circle
                    : Icons.circle_outlined,
                color: isSelected
                    ? const Color(0xFFeca201)
                    : Colors.white54,
              )
                  : null,
              title: Text(
                content,
                style: TextStyle(
                  color: isCompleted ? Colors.white38 : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
