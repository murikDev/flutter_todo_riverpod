class TodoItem {
  final String id;
  final String content;
  final bool isComplited;
  final DateTime createdAt;
  final DateTime? completedAt;



  const TodoItem({
    required this.id,
    required this.content,
    this.isComplited = false,
    required this.createdAt,
    this.completedAt
  });

  TodoItem copyWith({
    String? id,
    String? content,
    bool? isComplited,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return TodoItem(
      id: id ?? this.id,
      content: content ?? this.content,
      isComplited: isComplited ?? this.isComplited,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

}
