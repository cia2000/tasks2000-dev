class Task {
  const Task({
    required this.id,
    required this.title,
    this.description,
    this.important,
    this.urgent,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String?,
    important: json['important'] as bool?,
    urgent: json['urgent'] as bool?,
  );

  final String id;
  final String title;
  final String? description;
  final bool? important;
  final bool? urgent;
}
