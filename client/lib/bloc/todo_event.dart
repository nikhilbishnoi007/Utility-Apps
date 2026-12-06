abstract class TodoEvent {}

class AddTask extends TodoEvent{
  final String title;
  AddTask({required this.title});
}