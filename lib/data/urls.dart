class Urls {
  static const String base = 'https://task.teamrabbil.com/api/v1';

  // Auth
  static const String registration = '$base/registration';
  static const String login = '$base/login';

  // Tasks
  static const String createTask = '$base/createTask';
  static const String listTask = '$base/listTask';
  static const String updateTask = '$base/updateTask';
  static const String deleteTask = '$base/deleteTask';
  static const String updateTaskStatus = '$base/updateTaskStatus';

  // Profile
  static const String profile = '$base/profileDetails';
  static const String profileUpdate = '$base/profileUpdate';
}
