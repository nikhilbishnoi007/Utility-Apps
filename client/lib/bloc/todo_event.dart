import 'package:multiple_screens/models/filter.dart';

abstract class TodoEvent {}

class AddTask extends TodoEvent{
  final String title;

  AddTask({required this.title});
}

class ToggleTask extends TodoEvent{
  final int id;
  ToggleTask({required this.id});
}

class DeleteTask extends TodoEvent{
  final int id;
  DeleteTask({required this.id});
}

class ChangeFilter extends TodoEvent{
  final TodoFilter filter;
  ChangeFilter({required this.filter});
}