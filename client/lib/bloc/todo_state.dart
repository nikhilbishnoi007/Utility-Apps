import 'package:multiple_screens/models/filter.dart';
import 'package:multiple_screens/models/todo_model.dart';

class TodoState {
  final List<Task> task;
  final TodoFilter filter;
  final String? errorMessage;
  TodoState({
    this.task = const [],
    this.filter = TodoFilter.all,
    this.errorMessage,
  });
  List<Task> get visiableTask {
    switch (filter) {
      case TodoFilter.active:
        return task.where((t) => !t.done).toList();
      case TodoFilter.done:
        return task.where((t) => t.done).toList();
      case TodoFilter.all:
        return task;
    }
  }

  int get doneCount => task.where((t) => t.done).length;

  TodoState copyWith({
    List<Task>? task,
    TodoFilter? filter,
    String? errorMessage,
    bool clearMessage = false,
  }) {
    return TodoState(
      task: task ?? this.task,
      filter: filter ?? this.filter,
      errorMessage: clearMessage ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
