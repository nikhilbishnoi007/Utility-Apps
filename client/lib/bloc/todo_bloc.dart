import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multiple_screens/bloc/todo_event.dart';
import 'package:multiple_screens/bloc/todo_state.dart';
import 'package:multiple_screens/models/todo_model.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoState()) {
    on<AddTask>(_onAddTask);
    on<ToggleTask>(_onToggleTask);
    on<DeleteTask>(_onDeleteTask);
    on<ChangeFilter>(_onChangeFilter);
  }
  void _onAddTask(AddTask event, Emitter<TodoState> emit) {
    final title = event.title.trim();
    if (title.isEmpty) {
      emit(state.copyWith(errorMessage: 'Task title cannot be empty'));
      emit(state.copyWith(clearMessage: true));
      return;
    }
    final nextId = state.task.isEmpty
        ? 0
        : state.task.map((t) => t.id).reduce(max) + 1;
    emit(
      state.copyWith(
        task: [
          Task(id: nextId, title: title),
          ...state.task,
        ],
        clearMessage: true
      ),
    );
  }
  void _onToggleTask(ToggleTask event,Emitter<TodoState> emit){
   final updated=state.task
    .map((t)=>t.id==event.id? t.copyWith(done: !t.done):t)
    .toList();
  emit(state.copyWith(task: updated));
  }
  void _onDeleteTask(DeleteTask event,Emitter<TodoState> emit){
    final updated=state.task
    .where((t)=>t.id!=event.id).toList();
    emit(state.copyWith(task: updated));
  }
  void _onChangeFilter(ChangeFilter event,Emitter<TodoState>emit){
    emit(state.copyWith(filter: event.filter));
  }
}
