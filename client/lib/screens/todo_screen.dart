import 'package:flutter/material.dart';
import 'package:multiple_screens/models/filter.dart';
import 'package:multiple_screens/models/todo_model.dart';
import 'package:multiple_screens/widgets/todo_widgets.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  static const Color _orange = Color(0xFFE8833A);

  final TextEditingController _controller = TextEditingController();
  final List<Task> _tasks = [];
  int _nextId = 0;
  TodoFilter _filter = TodoFilter.all;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Task> get _visible {
    switch (_filter) {
      case TodoFilter.active:
        return _tasks.where((t) => !t.done).toList();
      case TodoFilter.done:
        return _tasks.where((t) => t.done).toList();
      case TodoFilter.all:
        return _tasks;
    }
  }

  int get _doneCount => _tasks.where((t) => t.done).length;

  void _add() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _tasks.insert(0, Task(id: _nextId++, title: text));
      _controller.clear();
    });
  }

  void _toggle(Task task) => setState(() => task.done = !task.done);

  void _remove(Task task) => setState(() => _tasks.remove(task));

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final tasks = _visible;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Todo',
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Track your tasks',
                style: textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
              ),
              const SizedBox(height: 24),
              BuildSummaryCard(
                tasks: tasks,
                doneCount: _doneCount,
                orange: _orange,
              ),
              const SizedBox(height: 20),
              BuildAddRow(controller: _controller, orange: _orange, add: _add),
              const SizedBox(height: 16),
              BuildFilter(
                filter: _filter,
                orange: _orange,
                onChanged: (value) => setState(() => _filter = value),
              ),
              const SizedBox(height: 16),
              if (tasks.isEmpty)
                BuildEmptyState(filter: _filter)
              else
                ...tasks.map(
                  (task) => BuildTile(
                    task: task,
                    orange: _orange,
                    remove: () => _remove(task),
                    toggle: () => _toggle(task),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

}