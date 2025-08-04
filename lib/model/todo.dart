class Todo {
  Todo({
    required  this.id,
    required this.created_by,
    required this.title,
    this.description,
    this.path_name,
    required this.created_at,

  });

  final int? id;
    final String? created_by;
 final String? title;
  final String? description;
  final String? path_name;
  final DateTime created_at;


factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      created_by: json['created_by'],
      title: json['title'],
      description: json['description'],
      path_name: json['path_name'],
      created_at: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_by': created_by,
      'title': title,
      'description': description,
      'path_name': path_name,
      'created_at': created_at.toIso8601String(),
    };
  }
  
}