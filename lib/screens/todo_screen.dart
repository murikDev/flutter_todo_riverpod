import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_study/dialogs/todo_dialog.dart';
import 'package:riverpod_study/widgets/todo_card.dart';
import 'package:riverpod_study/widgets/todo_search_bar.dart';

import '../models/todo_item.dart';
import '../providers/todo_provider.dart';
import '../widgets/search_todo_list.dart';
import '../widgets/incomplete_todo_list.dart';
import '../widgets/completed_todo_list.dart';

class TodoScreen extends ConsumerStatefulWidget {
  const TodoScreen({super.key});

  @override
  ConsumerState createState() => _TodoProScreenState();
}

class _TodoProScreenState extends ConsumerState<TodoScreen> {
  late final TextEditingController _todoController;
  late final TextEditingController _searchController;

  Set<String> _selectedTodoIds = {};
  bool _isMultiSelecting = false;
  bool _isExpanded = false;
  String _searchQuery = '';

  void _toggleMultiSelection() {
    setState(() {
      _isMultiSelecting = !_isMultiSelecting;
      if (!_isMultiSelecting) _selectedTodoIds.clear();
    });
  }

  void _toggleTodoSelection(String todoId) {
    setState(() {
      _selectedTodoIds.contains(todoId)
          ? _selectedTodoIds.remove(todoId)
          : _selectedTodoIds.add(todoId);
    });
  }

  void _toggleAllTodoSelection() {
    final todos = ref.read(todoListControllerProvider.notifier).state.incompleteTodos;
    setState(() {
      if (todos.length == _selectedTodoIds.length) {
        _selectedTodoIds.clear();
      } else {
        _selectedTodoIds.addAll(todos.map((e) => e.id));
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _todoController = TextEditingController();
    _searchController = TextEditingController();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.trim().toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _todoController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void handleSave(String? id, bool? isComplete) {
    final controller = ref.read(todoListControllerProvider.notifier);
    final content = _todoController.text.trim();

    if (id != null && isComplete != null) {
      controller.update(id, content, isComplete);
    } else {
      controller.addTodo(content);
    }
    _todoController.clear();
    FocusScope.of(context).unfocus();
    Navigator.pop(context);
  }

  void _openCreateTodoDialog(String? id, bool? isComplete) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => TodoDialog(
        id: id,
        isComplete: isComplete,
        controller: _todoController,
        handleSave: handleSave,
      ),
    ).then((_) => _todoController.clear());
  }

  @override
  Widget build(BuildContext context) {
    final todoState = ref.watch(todoListControllerProvider);
    final controller = ref.read(todoListControllerProvider.notifier);

    final allTodos = [
      ...todoState.incompleteTodos,
      ...todoState.completedTodos,
    ];

    final List<TodoItem> searchResults = _searchQuery.isEmpty
        ? []
        : allTodos
        .where((t) => t.content.toLowerCase().contains(_searchQuery))
        .toList();

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        title: _isMultiSelecting
            ? Text(
          _selectedTodoIds.isNotEmpty
              ? "Saýlanan: ${_selectedTodoIds.length}"
              : "Belliklerden saýlaň",
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : null,
        backgroundColor: _isMultiSelecting ? const Color(0xFF101010) : Colors.black,
        leading: _isMultiSelecting
            ? IconButton(
          icon: const Icon(Icons.close_outlined, color: Colors.white),
          onPressed: () {
            setState(() {
              _isMultiSelecting = false;
              _selectedTodoIds.clear();
            });
          },
        )
            : null,
        actions: _isMultiSelecting
            ? [
          IconButton(
            icon: Icon(
              Icons.playlist_add_check_outlined,
              color: (todoState.incompleteTodos.length == _selectedTodoIds.length)
                  ? Colors.blueAccent
                  : Colors.white,
            ),
            onPressed: _toggleAllTodoSelection,
          ),
        ]
            : [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TodoSearchBar(controller: _searchController),
              const SizedBox(height: 12),
              if (_searchQuery.isNotEmpty)
                SearchTodoList(
                  searchResults: searchResults,
                  onTap: (todo) {
                    _todoController.text = todo.content;
                    _openCreateTodoDialog(todo.id, todo.isComplited);
                  },
                  onComplete: (id) => controller.markAsCompleted(id),
                )
              else ...[
                IncompleteTodoList(
                  todos: todoState.incompleteTodos,
                  isMultiSelecting: _isMultiSelecting,
                  selectedIds: _selectedTodoIds,
                  onSelect: _toggleTodoSelection,
                  onMultiSelectToggle: _toggleMultiSelection,
                  onEdit: (todo) {
                    _todoController.text = todo.content;
                    _openCreateTodoDialog(todo.id, todo.isComplited);
                  },
                  onComplete: (id) => controller.markAsCompleted(id),
                ),
                const SizedBox(height: 8),
                if (todoState.completedTodos.isNotEmpty)
                  CompletedTodoList(
                    todos: todoState.completedTodos,
                    isExpanded: _isExpanded,
                    onExpand: (isOpen) => setState(() => _isExpanded = isOpen),
                    isMultiSelecting: _isMultiSelecting,
                    selectedIds: _selectedTodoIds,
                    onSelect: _toggleTodoSelection,
                    onMultiSelectToggle: _toggleMultiSelection,
                    onEdit: (todo) {
                      _todoController.text = todo.content;
                      _openCreateTodoDialog(todo.id, todo.isComplited);
                    },
                    onIncomplete: (id) => controller.markAsIncompleted(id),
                  ),
              ],
            ],
          ),
        ),
      ),
      floatingActionButton: _isMultiSelecting
          ? null
          : FloatingActionButton(
        onPressed: () => _openCreateTodoDialog(null, null),
        backgroundColor: const Color(0xFFeca201),
        shape: const CircleBorder(),
        child: const Icon(Icons.add_outlined, color: Colors.white),
      ),
      bottomNavigationBar: _isMultiSelecting
          ? BottomAppBar(
        color: const Color(0xFF101010),
        height: 70,
        child: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.white),
          onPressed: () {
            controller.deleteSelectedTodos(_selectedTodoIds);
            setState(() {
              _selectedTodoIds.clear();
              _isMultiSelecting = false;
            });
          },
        ),
      )
          : null,
    );
  }
}
