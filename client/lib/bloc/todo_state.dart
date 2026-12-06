import 'package:multiple_screens/models/todo_model.dart';

abstract class TodoState {}

enum TodoFilter { all, active, done }
class TodoInitialState extends TodoState{}

class TodoLoadState extends TodoState{
  final List<Task> tasks;
  final TodoFilter filter;
  final String? errorMessage;

 TodoLoadState({this.errorMessage,this.filter=TodoFilter.all,this.tasks=const []});
  
}

class TodoSuccessState extends TodoState{}

class TodoFailureState extends TodoState{
  final String msg;
  TodoFailureState(this.msg);
}