import 'package:flutter/material.dart';
import 'package:multiple_screens/models/filter.dart';
import 'package:multiple_screens/models/todo_model.dart';

class BuildSummaryCard extends StatelessWidget {
  final List<Task> tasks;
  final int doneCount;
  final Color orange;
  const BuildSummaryCard({
    super.key,
    required this.tasks,
    required this.doneCount,
    required this.orange,
  });
  @override
  Widget build(BuildContext context) {
    final total = tasks.length;
    final progress = total == 0 ? 0.0 : doneCount / total;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: orange.withAlpha(28),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: orange,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.checklist_rounded, color: Colors.white),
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
                '$doneCount',
                style: TextStyle(
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                  color: orange,
                ),
              ),
              SizedBox(width: 6),
              Padding(
                padding: EdgeInsets.only(bottom: 8),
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
              valueColor: AlwaysStoppedAnimation<Color>(orange),
            ),
          ),
        ],
      ),
    );
  }
}

class BuildAddRow extends StatelessWidget {
  final TextEditingController controller;
  final Color orange;
  final VoidCallback add;
  const BuildAddRow({
    super.key,
    required this.controller,
    required this.orange,
    required this.add,
  });

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    return Form(
      key: formKey,
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              textInputAction: TextInputAction.done,
              style: const TextStyle(fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Add a new task',
                prefixIcon: Icon(Icons.edit_rounded, color: orange),
                filled: true,
                fillColor: Colors.grey.withAlpha(25),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: orange, width: 2),
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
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
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  add();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: orange,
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
}

class BuildFilter extends StatelessWidget {
  final TodoFilter filter;
  final Color orange;
  final ValueChanged<TodoFilter> onChanged;
  const BuildFilter({
    super.key,
    required this.filter,
    required this.orange,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) {
    Widget chip(String label, TodoFilter value) {
      final selected = filter == value;
      return Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ChoiceChip(
          label: Text(label),
          selected: selected,
          showCheckmark: false,
          onSelected: (_) => onChanged(value),
          selectedColor: orange,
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
        chip('All', TodoFilter.all),
        chip('Active', TodoFilter.active),
        chip('Done', TodoFilter.done),
      ],
    );
  }
}

class BuildEmptyState extends StatelessWidget {
  final TodoFilter filter;
  const BuildEmptyState({super.key, required this.filter});
  @override
  Widget build(BuildContext context) {
    final message = switch (filter) {
      TodoFilter.all => 'No tasks yet.\nAdd your first one above.',
      TodoFilter.active => 'No active tasks.',
      TodoFilter.done => 'No completed tasks yet.',
    };
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Column(
          children: [
            Icon(Icons.inbox_rounded, size: 48, color: Colors.grey[400]),
            SizedBox(height: 12),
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

class BuildTile extends StatelessWidget {
  final Task task;
  final Color orange;
  final VoidCallback remove;
  final VoidCallback toggle;
  const BuildTile({
    super.key,
    required this.task,
    required this.orange,
    required this.remove,
    required this.toggle,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10),
      child: Dismissible(
        key: ValueKey(task.id),
        direction: DismissDirection.endToStart,
        onDismissed: (_) => remove(),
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
            color: task.done ? orange.withAlpha(18) : Colors.grey.withAlpha(25),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => toggle(),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: task.done ? orange : Colors.transparent,
                    border: Border.all(color: orange, width: 2),
                  ),
                  child: task.done
                      ? const Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: Colors.white,
                        )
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
                onPressed: () => remove(),
                icon: Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
