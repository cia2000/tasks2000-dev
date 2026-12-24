

/// Represents a task with its unique identifier, title, description, 
/// and priority flags.
class Task {
  const Task({
    required this.id,
    required this.title,
    this.description,
    this.important,
    this.urgent,
  });

  // Creates a Task instance from a JSON map. It parses the necessary fields
  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String?,
    important: json['important'] as bool?,
    urgent: json['urgent'] as bool?,
  );

  // The unique identifier of the task.
  final String id;
  final String title;
  final String? description;
  final bool? important;
  final bool? urgent;
}
