import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multiple_screens/bloc/todo_bloc.dart';
import 'package:multiple_screens/bloc/todo_event.dart';
import 'package:multiple_screens/bloc/todo_state.dart';
import 'package:multiple_screens/widgets/todo_widgets.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  static const Color _orange = Color(0xFFE8833A);

  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }



  void _submit(BuildContext context) {
   context.read<TodoBloc>().add(AddTask(title: _controller.text));
    _controller.clear();
  }



  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
  

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<TodoBloc, TodoState>(
          listenWhen: (previous,current){
           return  current.errorMessage!=null && previous.errorMessage!=current.errorMessage;
          },
          listener: (context, state) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          },
          builder: (context, state) {
            final tasks=state.visiableTask;
            return SingleChildScrollView(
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
                    style: textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 24),
                  BuildSummaryCard(
                    tasks: tasks,
                    doneCount: state.doneCount,
                    orange: _orange,
                  ),
                  const SizedBox(height: 20),
                  BuildAddRow(
                    controller: _controller,
                    orange: _orange,
                    add: () => _submit(context)  ,
                  ),
                  const SizedBox(height: 16),
                  BuildFilter(
                    filter: state.filter,
                    orange: _orange,
                    onChanged: (value) =>context.read<TodoBloc>().add(ChangeFilter(filter: value))
                  ),
                  const SizedBox(height: 16),
                  if (tasks.isEmpty)
                    BuildEmptyState(filter: state.filter)
                  else
                    ...tasks.map(
                      (task) => BuildTile(
                        task: task,
                        orange: _orange,
                        remove: () => context.read<TodoBloc>().add(DeleteTask(id:task.id)),
                        toggle: () => context.read<TodoBloc>().add(ToggleTask(id: task.id)),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
