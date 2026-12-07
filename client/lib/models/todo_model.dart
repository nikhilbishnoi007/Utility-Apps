class Task {
  final int id;
  String title;
  bool done;

  Task({required this.id, required this.title, this.done = false});
  Task copyWith({String? title, bool? done}) {
    return Task(id: id, title: title ?? this.title, done: done ?? this.done);
  }
}
