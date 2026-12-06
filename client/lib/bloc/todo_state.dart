import 'package:multiple_screens/models/todo_model.dart';

abstract class TodoState {}

class TodoInitialState extends TodoState{}

class TodoLoadState extends TodoState{
    List<Task> tasks = [];
    void addTask(Task task){
     tasks.add(task);
    }
}

class TodoSuccessState extends TodoState{}

class TodoFailureState extends TodoState{
  final String msg;
  TodoFailureState(this.msg);
}