class TaskModel {
  final int? id;
  String title;
  String description;
  String status; // new, in_progress, completed, canceled
  String? createdAt;

  TaskModel({
    this.id,
    required this.title,
    required this.description,
    this.status = 'new',
    this.createdAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      status: json['status'] ?? 'new',
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'status': status,
    };
  }
}
