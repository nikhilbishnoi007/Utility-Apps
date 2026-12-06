import 'package:flutter/material.dart';
import 'package:multiple_screens/models/todo_model.dart';

enum _Filter { all, active, done }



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
  _Filter _filter = _Filter.all;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<Task> get _visible {
    switch (_filter) {
      case _Filter.active:
        return _tasks.where((t) => !t.done).toList();
      case _Filter.done:
        return _tasks.where((t) => t.done).toList();
      case _Filter.all:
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
              _buildSummaryCard(),
              const SizedBox(height: 20),
              _buildAddRow(),
              const SizedBox(height: 16),
              _buildFilters(),
              const SizedBox(height: 16),
              if (tasks.isEmpty)
                _buildEmptyState()
              else
                ...tasks.map(_buildTile),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard() {
    final total = _tasks.length;
    final progress = total == 0 ? 0.0 : _doneCount / total;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _orange.withAlpha(28),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _orange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.checklist_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Progress',
                style: TextStyle(fontSize: 14, color: Colors.grey[700]),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$_doneCount',
                style: const TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: _orange,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'of $total done',
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white,
              valueColor: const AlwaysStoppedAnimation<Color>(_orange),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddRow() {
    final formKey=GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: _controller,
              textInputAction: TextInputAction.done,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Add a new task',
                prefixIcon: const Icon(Icons.edit_rounded, color: _orange),
                filled: true,
                fillColor: Colors.grey.withAlpha(25),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: _orange, width: 2),
                ),
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return 'This field is required';
                }
                return null;
              },
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            height: 56,
            width: 56,
            child: ElevatedButton(
              onPressed: (){
                if(formKey.currentState!.validate()){
                  _add();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _orange,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Icon(Icons.add_rounded, size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    Widget chip(String label, _Filter value) {
      final selected = _filter == value;
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ChoiceChip(
          label: Text(label),
          selected: selected,
          showCheckmark: false,
          onSelected: (_) => setState(() => _filter = value),
          selectedColor: _orange,
          backgroundColor: Colors.grey.withAlpha(25),
          side: BorderSide.none,
          labelStyle: TextStyle(
            color: selected ? Colors.white : Colors.grey[700],
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      );
    }

    return Row(
      children: [
        chip('All', _Filter.all),
        chip('Active', _Filter.active),
        chip('Done', _Filter.done),
      ],
    );
  }

  Widget _buildTile(Task task) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Dismissible(
        key: ValueKey(task.id),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => _remove(task),
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(
            color: Colors.redAccent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.delete_rounded, color: Colors.white),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: task.done ? _orange.withAlpha(18) : Colors.grey.withAlpha(25),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => _toggle(task),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: task.done ? _orange : Colors.transparent,
                    border: Border.all(color: _orange, width: 2),
                  ),
                  child: task.done
                      ? const Icon(Icons.check_rounded,
                          size: 16, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    decoration: task.done ? TextDecoration.lineThrough : null,
                    color: task.done ? Colors.grey : null,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => _remove(task),
                icon: Icon(Icons.delete_outline_rounded,
                    color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final message = switch (_filter) {
      _Filter.all => 'No tasks yet.\nAdd your first one above.',
      _Filter.active => 'No active tasks.',
      _Filter.done => 'No completed tasks yet.',
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.inbox_rounded, size: 48, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}